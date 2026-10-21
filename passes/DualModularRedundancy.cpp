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

    errs() << "Beginning analysis on " << Function.getName() << " function \n";

    TotalDefUseChains = 0;
    NextCopyID = 0;
    Chains.clear();
    Duplicates.clear();

    /* 
    
      Phase I: 
      
      Discover every def-use chain
    */
    for (BasicBlock &BB : Function) {
      for (Instruction &Def : BB) {

        // if the instruction is a void type, like "ret" or "store", skip over them
        // since they don't produce SSA values
        if (Def.getType()->isVoidTy()) continue;

        // TODO potentially add more guard clauses depending on what we don't want to duplicate
        
        // LLVM's custom std::vector implementation
        // starts off stack allocated, as it grows larger, it goes to heap
        // meant to reduce performance overheard
        SmallVector<Instruction *, 16> Chain;
        Chain.push_back(&Def);
        
        // for this current chain & defintion instruction, find ALL of it's uses
        FindUses(Chain, &Def);
      }
    }

    errs() << "\n--- Def-use chains ---\n";

    for (const SmallVector<Instruction *, 16> &Chain : Chains){
      PrintChain(Chain);
    }

    /*
      Phase II: 
      
      Create all duplicate chains. for better separation of concerns, 
      his phase is only concerned with duplicating instructions, we 
      will manipulate the actual operands to adhere to the DMR 
      convention in Phase III. 
    */
    errs() << "\n--- Creating duplicates ---\n";

    for (const SmallVector<Instruction *, 16> &Chain : Chains){
      CreateDuplicates(Chain);
    }

    /*
      Phase III:

      Adjust the operands for the newly duplicated operands. In short, 
      the duplicated chains should run "parallel" to the original chains, 
      and use the "_dmr" suffixed SSA values as their source operands. This 
      ensures the duplicated chains do not "intersect" with the original chains. 

      Example w/ Phase III:

      %mul = fmul double 4.000000e+00, %call89
        %mul_dmr = fmul double 4.000000e+00, %call89
        
      %mul90 = fmul double %63, %mul
        %mul90_dmr = fmul double %63, %mul_dmr
        
      %div = fdiv double %mul90, 1.800000e+02
        %div_dmr = fdiv double %mul90_dmr, 1.800000e+02

    */
    // errs() << "\n--- Repairing duplicate operands ---\n";


    PrintFirstTenDuplicates();

    RepairDuplicateOperands();

    errs() << "\nFunction " << Function.getName()
           << " had a total of " << TotalDefUseChains
           << " def-use chains\n";

    errs() << "====================================================\n";
    errs() << "====================================================\n";
    errs() << "====================================================\n";

    // pass "may have" changed the function therefore, any cached versions of 
    // this function invalidated 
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
    errs() << "Def-use chain:\n";

    for (Instruction *I : Chain)
      errs() << "  " << *I << "\n";

    errs() << "\n";
  }

/*
  Recursively find all def-use chains.

  Chain contains the current path.
  Current is the instruction whose users are examined.
*/
void FindUses(SmallVector<Instruction *, 16> Chain,
              Instruction *Current) {
  
  bool HasInstructionUser = false;

  for (Use &UseRecord : Current->uses()) {
    Instruction * User = dyn_cast<Instruction>(UseRecord.getUser());
    
    if (!User) continue;

    HasInstructionUser = true;

    SmallVector<Instruction *, 16> NextChain = Chain;
    NextChain.push_back(User);

    FindUses(NextChain, User);
  }

  if (!HasInstructionUser) {
    ++TotalDefUseChains;
    Chains.push_back(std::move(Chain));
  }
}

  /*
    Create duplicates for a chain.

    This function only duplicates and records them, however the actual operands
    may be incorrect after this stage, which will be handled by RepairDuplicateOperands().
  */
  void CreateDuplicates(const SmallVectorImpl<Instruction *> &Chain) {

    for (Instruction *OriginalInstruction : Chain) {

      // for the time being, don't duplicate anything that touches memory
      if (isa<AllocaInst>(OriginalInstruction) || OriginalInstruction->mayReadOrWriteMemory()) continue;

      // from above - skip instructions that do not produce SSA values
      // this is inclusive of terminator instructions (br)
      if (OriginalInstruction->getType()->isVoidTy()) continue;

      // do not duplicate the same instruction twice
      if (Duplicates.contains(OriginalInstruction)) continue;

      // terminators must remain the final instruction in a block 
      // if (OriginalInstruction->isTerminator()) continue;

      // clone the instruction (creates a deep copy)
      Instruction *DuplicateInstruction = OriginalInstruction->clone();

      // assign a readable name using the original name
      // Twine is the LLVM idiomatic structure to concatenate strings
      if (OriginalInstruction->hasName()) {
        DuplicateInstruction->setName(
            Twine(OriginalInstruction->getName()) + "_dmr");
      // in certain cases, like when returning from call, the instruction doesn't 
      // have a specific name, in that case, handle it differently
      } else {
        DuplicateInstruction->setName(
            Twine("dmr_copy_") + Twine(NextCopyID++));
      }

      // insert the duplicate instruction immediately after the original instruction
      DuplicateInstruction->insertAfter(OriginalInstruction);

      // save the duplicate instruction in the DenseMap
      Duplicates[OriginalInstruction] = DuplicateInstruction;

      errs() << "Created duplicate:\n"
             << "  original:  " << *OriginalInstruction << "\n"
             << "  duplicate: " << *DuplicateInstruction << "\n\n";
    }
  }

  /*
    Replace operands in every duplicate after all duplicates exist.

    This fixes cases where a user was cloned before its operand.
  */
  void RepairDuplicateOperands() {

    for (auto &[OriginalInstruction, DuplicateInstruction] : Duplicates) {

      errs() << "Before operand repair:\n"
             << "  original instruction:  " << *OriginalInstruction << "\n"
             << "  duplicate instruction: " << *DuplicateInstruction << "\n";

      for (unsigned OperandIndex = 0; OperandIndex < DuplicateInstruction->getNumOperands(); OperandIndex++) {

        Value *Operand = DuplicateInstruction->getOperand(OperandIndex);

        errs() << "  operand " << OperandIndex
               << " before repair: " << *Operand << "\n";
        
        // type cast operand to an instruction before doing DenseMap lookup
        auto *OperandInstruction = dyn_cast<Instruction>(Operand);
        if (!OperandInstruction) {
          errs() << "    no instruction duplicate (constant or argument)\n";
          continue;
        }
        
        // get the operand duplicate instruction that corresponds to the original instruction
        Value *DuplicateValue = Duplicates.lookup(OperandInstruction);
        if (!DuplicateValue) {
          errs() << "    no duplicate found for defining instruction: "
                 << *OperandInstruction << "\n";
          continue;
        }


        errs() << "    replacing with: " << *DuplicateValue << "\n";

        // repair the duplicate instruction to use the duplicated operand name so it reads correctly
        DuplicateInstruction->setOperand(
            OperandIndex,
            DuplicateValue);

        errs() << "  operand " << OperandIndex
               << " after repair:  "
               << *DuplicateInstruction->getOperand(OperandIndex) << "\n";
      }

      errs() << "After operand repair:\n"
             << "  original instruction:  " << *OriginalInstruction << "\n"
             << "  duplicate instruction: " << *DuplicateInstruction << "\n\n";
    }
  }

  // helper function just to see what's being printed from the map
  void PrintFirstTenDuplicates() {
    errs() << "\n--- First 10 entries in Duplicates ---\n";

    unsigned EntryCount = 0;
    for (const auto &[OriginalInstruction, DuplicateInstruction] : Duplicates) {
      errs() << "Entry " << EntryCount + 1 << ":\n"
             << "  original:  " << *OriginalInstruction << "\n"
             << "  duplicate: " << *DuplicateInstruction << "\n";

      if (++EntryCount == 10)
        break;
    }

    errs() << "  displayed " << EntryCount << " entr"
           << (EntryCount == 1 ? "y" : "ies") << "\n\n";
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
