// DMR transformation implemented as an LLVM new-pass-manager plugin.
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/DenseSet.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Dominators.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"

#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/Intrinsics.h"
#include "llvm/Transforms/Utils/BasicBlockUtils.h"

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
    InstrumentedComparisons.clear();

    // Discover the same leaf-ending def-use paths as the original DMR pass.
    for (BasicBlock &BB : F) {
      for (Instruction &I : BB) {
        Instruction *Def = &I;
        if (Def->getType()->isVoidTy())
          continue;

        SmallVector<Instruction *, 16> Chain;
        Chain.push_back(Def);
        DenseSet<Instruction *> Visited;
        Visited.insert(Def);
        FindUses(Chain, Def, Visited);
      }
    }

    // Clone each eligible instruction once, even if it appears on many paths.
    for (const auto &Chain : Chains){
      CreateDuplicates(Chain);
    }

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
  DenseSet<Instruction *> InstrumentedComparisons;

  void CompareOriginalAndDuplicate(const SmallVector<SmallVector<Instruction *, 16>, 64>& Chains){
    for (const auto& Chain : Chains){
      if (DEBUG_MODE) {
        errs() << "=========== Start of a new chain: ===========\n";
        for (const auto& Instruction : Chain)
          errs() << *Instruction << "\n";
      }

      // A chain can end in a non-duplicated instruction such as printf.
      // Walk backward to find the last instruction that actually has a DMR
      // copy, so the chain's duplicated result still gets compared.
      Instruction *LastComparableInstruction = nullptr;
      for (auto It = Chain.rbegin(); It != Chain.rend(); ++It) {
        if (Duplicates.count(*It)) {
          LastComparableInstruction = *It;
          break;
        }
      }

      // for (const auto& [key, val] : Duplicates){
      //   errs() << *key << " --> " << *val << "\n";
      // }

      auto LastComparableInstructionDup = Duplicates.find(LastComparableInstruction);

      if (LastComparableInstructionDup != Duplicates.end()){
        if (DEBUG_MODE)
          errs() << "Duplicate: " << *LastComparableInstructionDup->second << "\n";

        /* 
          take the chain you were just on
          just before the last instruction, 
          take LastComparableInstruction and LastComparableInstructionDup
          and put them in a comparison sort of operation
          if they are the same, it's cool continue
          if they are different, then crash the program
        */

      InstrumentChainComparison(Chain, LastComparableInstruction,
                                LastComparableInstructionDup->second);
      }

      

      if (DEBUG_MODE)
        errs() << "=========== End of a chain ===========\n\n";
    }
  }

  // find all the uses of a particular defintion
  void FindUses(SmallVector<Instruction *, 16> Chain, Instruction *Current,
                DenseSet<Instruction *> &Visited) {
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
      if (AlreadyOnPath || !Visited.insert(User).second)
        continue;

      HasInstructionUser = true;
      SmallVector<Instruction *, 16> NextChain = Chain;
      NextChain.push_back(User);
      FindUses(NextChain, User, Visited);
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

  // create the duplicate instructions based off the originals
  // alter the names for improved IR readability
  void CreateDuplicates(const SmallVector<Instruction *, 16> &Chain) {
    for (Instruction *Original : Chain) {
      LoadInst *Load = dyn_cast<LoadInst>(Original);
      bool IsSimpleLoad = Load && Load->isSimple();
      CallBase *Call = dyn_cast<CallBase>(Original);
      Function *Callee = Call ? Call->getCalledFunction() : nullptr;
      bool IsSafeCall = Callee && Callee->doesNotAccessMemory() &&
                        Callee->hasFnAttribute(Attribute::Speculatable);

      // Duplicate calls only when LLVM marks the callee as side-effect-free
      // and safe to execute speculatively. This includes llvm.fmuladd, while
      // excluding calls such as printf.
      if (isa<AllocaInst>(Original) || isa<PHINode>(Original) ||
          Original->isEHPad() || Original->isTerminator() ||
          (Call && !IsSafeCall) ||
          (Original->mayReadOrWriteMemory() && !IsSimpleLoad && !IsSafeCall) ||
          Original->getType()->isVoidTy() || 
          Duplicates.count(Original)
        )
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

  // modify duplicate (copied) instructions to use copied operands
  // this helps create "parallel" chains, that don't intersect until the comparison
  void RepairDuplicateOperands() {
    for (const auto &Entry : Duplicates) {
      Instruction *Copy = Entry.second;

      for (unsigned OperandIndex = 0; OperandIndex < Copy->getNumOperands(); ++OperandIndex) {
        Instruction *Operand = dyn_cast<Instruction>(Copy->getOperand(OperandIndex));
        
        
        if (!Operand) continue;
        
        if (DEBUG_MODE)
          errs() << "Copy: " << *Copy << " has " << Copy->getNumOperands() << " operands." << "\n";
        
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

  // perform the comparison between the two chains & setup trap block to force crash
  void InstrumentChainComparison(SmallVector<Instruction *, 16> Chain, 
    Instruction * LastComparableInstruction, 
    Instruction * LastComparableInstructionDup){
      if (Chain.empty() || !LastComparableInstruction ||
          !LastComparableInstructionDup)
        return;
        
      if (InstrumentedComparisons.count(LastComparableInstruction))
        return;

      Instruction *EndOfChain = Chain.back();
      Instruction *InsertBefore = EndOfChain;

      // The duplicate is inserted immediately after the original. If the
      // original is also the chain's last instruction, compare after the copy.
      if (EndOfChain == LastComparableInstruction){
        InsertBefore = LastComparableInstructionDup->getNextNode();
      }
      
      if (!InsertBefore || isa<PHINode>(InsertBefore) || InsertBefore->isEHPad())
        return;

      DominatorTree DT(*InsertBefore->getFunction());
      if (!DT.dominates(LastComparableInstruction, InsertBefore) ||
          !DT.dominates(LastComparableInstructionDup, InsertBefore))
        return;

      Type *Ty = LastComparableInstruction->getType();
      if (Ty != LastComparableInstructionDup->getType()) {
        errs() << "DMR comparison operands have different types\n";
        return;
      }

      // depending on whether the comparison is a int or float, do a comparison between
      // the instruction chains
      IRBuilder<> Builder(EndOfChain->getContext());
      Value *CompareChains = nullptr;
      if (Ty->isFloatingPointTy()) {
        Type *Bits = Builder.getIntNTy(Ty->getPrimitiveSizeInBits());
        Builder.SetInsertPoint(InsertBefore);
        Value *OriginalBits = Builder.CreateBitCast(LastComparableInstruction, Bits,
                                                   "chain.original.bits");
        Value *DuplicateBits = Builder.CreateBitCast(LastComparableInstructionDup, Bits,
                                                    "chain.duplicate.bits");
        CompareChains = Builder.CreateICmpNE(OriginalBits, DuplicateBits, "chain.diff");
      } else if (Ty->isIntOrPtrTy()) {
        CompareChains = Builder.CreateICmpNE(LastComparableInstruction,
                                             LastComparableInstructionDup,
                                             "chain.diff");
      // should never happen, but just incase
      } else {
        if (DEBUG_MODE)
          errs() << "DMR comparison does not support this result type: "
                 << *Ty << "\n";
        return;
      }
      
      Instruction *CompareInstruction = dyn_cast<Instruction>(CompareChains);
      if (!CompareInstruction) return;
      
      // insert before the last instruction compatible w/ comparison instructions
      if (!CompareInstruction->getParent())
        CompareInstruction->insertBefore(InsertBefore->getIterator());

      // CompareChains is true when the duplicated values differ. Split the
      // block here so true reaches llvm.trap and false continues normally.
      Instruction *TrapBlockTerminator =
          SplitBlockAndInsertIfThen(CompareChains, InsertBefore,
                                    /*Unreachable=*/true);
      IRBuilder<> TrapBuilder(TrapBlockTerminator);

      // create a trap function (terminates program execution)
      Function *TrapFunction = Intrinsic::getOrInsertDeclaration(
          InsertBefore->getModule(), Intrinsic::trap);
      
      // call the trap function in the dedicated trap basic block
      TrapBuilder.CreateCall(TrapFunction);
      
      // Store in a set to avoid duplicate chain comparisons
      InstrumentedComparisons.insert(LastComparableInstruction);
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
