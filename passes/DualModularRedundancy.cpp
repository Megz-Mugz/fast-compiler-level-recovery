// DMR transformation implemented as an LLVM new-pass-manager plugin.
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"

#include <string>

using namespace llvm;

namespace {

const bool DEBUG_MODE = false;

class DMRTransformation {
public:
  bool run(Function &F) {
    if (F.isDeclaration())
      return false;

    if (DEBUG_MODE)
      errs() << "Beginning DMR on function " << F.getName() << "\n";

    NextCopyID = 0;
    Chains.clear();
    Duplicates.clear();

    // Discover the same leaf-ending def-use paths as the original DMR pass.
    for (BasicBlock &BB : F) {
      for (Instruction &I : BB) {
        Instruction *Def = &I;
        if (Def->getType()->isVoidTy())
          continue;

        SmallVector<Instruction *, 16> Chain;
        Chain.push_back(Def);
        FindUses(Chain, Def);
      }
    }

    // Clone each eligible instruction once, even if it appears on many paths.
    for (const auto &Chain : Chains)
      CreateDuplicates(Chain);

    RepairDuplicateOperands();
    if (DEBUG_MODE)
      errs() << "Function " << F.getName() << " created "
             << Duplicates.size() << " duplicate instruction(s)\n";

    
    // for DMR, compare the original and _dmr'd value at the end, if there's a difference, crash the program
    CompareOriginalAndDuplicate(Chains);

    return !Duplicates.empty();
  }

private:
  unsigned NextCopyID;
  SmallVector<SmallVector<Instruction *, 16>, 64> Chains;
  DenseMap<Instruction *, Instruction *> Duplicates;

  void CompareOriginalAndDuplicate(const SmallVector<SmallVector<Instruction *, 16>, 64>& Chains){
    Instruction * LastComparableInstruction = nullptr;
    for (const auto& Chain : Chains){
      errs() << "=========== Start of a new chain: ===========" << "\n";
      for (const auto& Instruction : Chain){
        errs() << *Instruction << "\n";
        if (Instruction->hasName()){
          LastComparableInstruction = Instruction;
        }
      }
      auto LastComparableInstructionDup = Duplicates.find(LastComparableInstruction);

      if (LastComparableInstructionDup != Duplicates.end()){
        errs() << "Duplicate: " << *LastComparableInstructionDup->second << "\n";
      }

      /* 
      
      take the chain you were just on
      just before the last instruction, 
      take LastComparableInstruction and LastComparableInstructionDup
      and put them in a comparison sort of operation
      if they are the same, it's cool continue
      if they are different, then crash the program
      
      */

      errs() << "=========== End of a chain ===========" << "\n";
    }
  }

  void FindUses(SmallVector<Instruction *, 16> Chain, Instruction *Current) {
    bool HasInstructionUser = false;
    for (Use &Use : Current->uses()) {
      Instruction *User = dyn_cast<Instruction>(Use.getUser());
      if (!User) continue;

      // Memory-related def-use graphs can cycle through an alloca (for
      // example alloca -> store -> load -> store). Stop this path when it
      // reaches an instruction already on the current chain.
      bool AlreadyOnPath = false;
      for (Instruction *ChainInstruction : Chain) {
        if (ChainInstruction == User) {
          AlreadyOnPath = true;
          break;
        }
      }
      if (AlreadyOnPath)
        continue;

      HasInstructionUser = true;
      SmallVector<Instruction *, 16> NextChain = Chain;
      NextChain.push_back(User);
      FindUses(NextChain, User);
    }

    if (!HasInstructionUser) {
      Chains.push_back(Chain);
      if (DEBUG_MODE) {
        errs() << "Def-use chain:\n";
        for (Instruction *Inst : Chain)
          errs() << "  " << *Inst << "\n";
      }
    }
  }

  void CreateDuplicates(const SmallVector<Instruction *, 16> &Chain) {
    for (Instruction *Original : Chain) {
      LoadInst *Load = dyn_cast<LoadInst>(Original);
      bool IsSimpleLoad = Load && Load->isSimple();
      bool IsCall = isa<CallBase>(Original);

      if (isa<AllocaInst>(Original) ||
          (Original->mayReadOrWriteMemory() && !IsSimpleLoad && !IsCall) ||
          Original->getType()->isVoidTy() || Duplicates.count(Original))
        continue;

      Instruction *Copy = Original->clone();

      if (Original->hasName()) {
        Copy->setName(Original->getName().str() + "_dmr");
      } else {
        const std::string CopyID = std::to_string(NextCopyID++);
        Original->setName("original_" + CopyID);
        Copy->setName("dmr_copy_" + CopyID);
      }

      Copy->insertAfter(Original);
      Duplicates[Original] = Copy;
      if (DEBUG_MODE)
        errs() << "Created duplicate:\n  original:  " << *Original
               << "\n  duplicate: " << *Copy << "\n";
    }
  }

  void RepairDuplicateOperands() {
    for (const auto &Entry : Duplicates) {
      Instruction *Copy = Entry.second;

      for (unsigned OperandIndex = 0; OperandIndex < Copy->getNumOperands(); ++OperandIndex) {
        Instruction *Operand = dyn_cast<Instruction>(Copy->getOperand(OperandIndex));
        
        if (!Operand) continue;

        auto Duplicate = Duplicates.find(Operand);
        
        if (Duplicate != Duplicates.end()) {
          if (DEBUG_MODE)
            errs() << "Repairing operand of " << *Copy << " from " << *Operand
                   << " to " << *Duplicate->second << "\n";
          Copy->setOperand(OperandIndex, Duplicate->second);
        }
      }
    }
  }
  
};

class DualModularRedundancyPass
    : public PassInfoMixin<DualModularRedundancyPass> {
public:
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &) {
    return Transformation.run(F) ? PreservedAnalyses::none()
                                 : PreservedAnalyses::all();
  }

private:
  DMRTransformation Transformation;
};

} // namespace

extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo() {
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
