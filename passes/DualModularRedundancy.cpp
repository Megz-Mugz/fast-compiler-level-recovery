#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/Twine.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

namespace {

class DualModularRedundancyPass
    : public PassInfoMixin<DualModularRedundancyPass> {

public:
  PreservedAnalyses run(Function &Function, FunctionAnalysisManager &) {

    outs() << "Beginning analysis on "
           << Function.getName() << "\n";

    TotalDefUseChains = 0;
    NextCopyID = 0;
    Chains.clear();
    Duplicates.clear();

    // first phase: discover every def-use chain
    for (BasicBlock &BB : Function) {
      for (Instruction &Def : BB) {

        // skip instructions that do not produce an SSA value
        if (Def.getType()->isVoidTy())
          continue;

        SmallVector<Instruction *, 16> Chain;
        Chain.push_back(&Def);

        FindUses(Chain, &Def);
      }
    }

    outs() << "\n--- Def-use chains ---\n";

    for (const SmallVector<Instruction *, 16> &Chain : Chains)
      PrintChain(Chain);

    /*
      second phase: create all duplicates first.

      At this point, operands are still unchanged. This guarantees
      that every original instruction has a duplicate in Duplicates
      before operand replacement begins.
    */
    outs() << "\n--- Creating duplicates ---\n";

    for (const SmallVector<Instruction *, 16> &Chain : Chains)
      CreateDuplicates(Chain);

    /*
      third phase: repair duplicate operands.

      This is what connects the duplicate stream correctly.

        %mul = fmul double 4.0, %call89
        %mul_dmr = fmul double 4.0, %call89

        %mul90 = fmul double %63, %mul
        %mul90_dmr = fmul double %63, %mul_dmr
    */
    outs() << "\n--- Repairing duplicate operands ---\n";

    RepairDuplicateOperands();

    outs() << "\nFunction " << Function.getName()
           << " had a total of " << TotalDefUseChains
           << " def-use chains\n";

    outs() << "====================================================\n";
    outs() << "====================================================\n";
    outs() << "====================================================\n";

    return PreservedAnalyses::none();
  }

private:
  size_t TotalDefUseChains = 0;
  unsigned NextCopyID = 0;

  // stores complete chains found during discovery
  SmallVector<SmallVector<Instruction *, 16>, 64> Chains;

  // maps each original instruction to its duplicate
  DenseMap<Instruction *, Instruction *> Duplicates;

  /*
    Print one complete def-use chain.
  */
  void PrintChain(const SmallVectorImpl<Instruction *> &Chain) {
    outs() << "Def-use chain:\n";

    for (Instruction *I : Chain)
      outs() << "  " << *I << "\n";

    outs() << "\n";
  }

  /*
    Recursively find all def-use chains.

    Chain contains the current path.
    Current is the instruction whose users are examined.
  */
  void FindUses(SmallVector<Instruction *, 16> &Chain,
                Instruction *Current) {

    bool HasInstructionUser = false;

    for (Use &U : Current->uses()) {

      auto *User = dyn_cast<Instruction>(U.getUser());

      if (!User)
        continue;

      HasInstructionUser = true;

      // avoid infinite recursion through PHI nodes
      if (is_contained(Chain, User)) {
        outs() << "Cycle detected in def-use chain:\n";

        for (Instruction *I : Chain)
          outs() << "  " << *I << "\n";

        outs() << "  cycles back to: "
               << *User << "\n\n";

        continue;
      }

      Chain.push_back(User);
      FindUses(Chain, User);
      Chain.pop_back();
    }

    if (!HasInstructionUser) {
      ++TotalDefUseChains;
      Chains.push_back(Chain);
    }
  }

  /*
    Create duplicates for a chain.

    This function only creates clones and records them.
    Operand replacement happens later in RepairDuplicateOperands().
  */
  void CreateDuplicates(const SmallVectorImpl<Instruction *> &Chain) {

    for (Instruction *Original : Chain) {

      // do not duplicate the same instruction twice
      if (Duplicates.count(Original))
        continue;

      // skip instructions that do not produce SSA values
      if (Original->getType()->isVoidTy())
        continue;

      // terminators must remain the final instruction in a block
      if (Original->isTerminator())
        continue;

      // PHI nodes require special placement and handling
      if (isa<PHINode>(Original))
        continue;

      /*
        Skip memory instructions for now.

        Loads, stores, and allocas require coordinated memory handling.
      */
      if (isa<AllocaInst>(Original) ||
          Original->mayReadOrWriteMemory()) {
        continue;
      }

      // skip side-effecting instructions
      if (Original->mayHaveSideEffects())
        continue;

      // clone the instruction
      Instruction *Duplicate = Original->clone();

      // assign a readable name
      if (Original->hasName()) {
        Duplicate->setName(
            Twine(Original->getName()) + "_dmr");
      } else {
        Duplicate->setName(
            Twine("dmr_copy_") + Twine(NextCopyID++));
      }

      // insert the duplicate immediately after the original
      Duplicate->insertAfter(Original);

      // record the duplicate
      Duplicates[Original] = Duplicate;

      outs() << "Created duplicate:\n"
             << "  original:  " << *Original << "\n"
             << "  duplicate: " << *Duplicate << "\n\n";
    }
  }

  /*
    Replace operands in every duplicate after all duplicates exist.

    This fixes cases where a user was cloned before its operand.
  */
  void RepairDuplicateOperands() {

    for (auto &Entry : Duplicates) {
      Instruction *Original = Entry.first;
      Instruction *Duplicate = Entry.second;

      for (unsigned OperandIndex = 0;
           OperandIndex < Duplicate->getNumOperands();
           ++OperandIndex) {

        Value *Operand = Duplicate->getOperand(OperandIndex);

        auto *OperandInstruction = dyn_cast<Instruction>(Operand);

        // constants and arguments have no duplicate instruction
        if (!OperandInstruction)
          continue;

        auto ExistingDuplicate =
            Duplicates.find(OperandInstruction);

        if (ExistingDuplicate == Duplicates.end())
          continue;

        // connect this duplicate to the operand's duplicate
        Duplicate->setOperand(
            OperandIndex,
            ExistingDuplicate->second);
      }

      outs() << "Repaired duplicate:\n"
             << "  original:  " << *Original << "\n"
             << "  duplicate: " << *Duplicate << "\n\n";
    }
  }
};

} // namespace

extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo
llvmGetPassPluginInfo() {
  return {
      LLVM_PLUGIN_API_VERSION,
      "DualModularRedundancy",
      LLVM_VERSION_STRING,
      [](PassBuilder &PB) {
        PB.registerPipelineParsingCallback(
            [](StringRef Name, FunctionPassManager &FPM,
               ArrayRef<PassBuilder::PipelineElement>) {
              if (Name != "dual-modular-redundancy")
                return false;

              FPM.addPass(DualModularRedundancyPass());
              return true;
            });
      }};
}