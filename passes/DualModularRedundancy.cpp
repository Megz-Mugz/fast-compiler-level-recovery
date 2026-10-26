// Shared DMR transformation, built as either an LLVM 22 new-PM plugin or an
// LLVM 3.4 legacy-PM plugin for LLFI. Keep both wrappers on this implementation
// so the transformation logic cannot drift between the two toolchains.
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/Support/raw_ostream.h"

#ifdef LLFI_LEGACY_LLVM34
#include "llvm/Pass.h"
#else
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#endif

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
    for (Function::iterator BI = F.begin(), BE = F.end(); BI != BE; ++BI) {
      BasicBlock &BB = *BI;
      for (BasicBlock::iterator I = BB.begin(), E = BB.end(); I != E; ++I) {
        Instruction *Def = &*I;
        if (Def->getType()->isVoidTy())
          continue;

        SmallVector<Instruction *, 16> Chain;
        Chain.push_back(Def);
        FindUses(Chain, Def);
      }
    }

    // Clone each eligible instruction once, even if it appears on many paths.
    for (unsigned I = 0; I < Chains.size(); ++I)
      CreateDuplicates(Chains[I]);

    RepairDuplicateOperands();
    if (DEBUG_MODE)
      errs() << "Function " << F.getName() << " created "
             << Duplicates.size() << " duplicate instruction(s)\n";
    return !Duplicates.empty();
  }

private:
  unsigned NextCopyID;
  SmallVector<SmallVector<Instruction *, 16>, 64> Chains;
  DenseMap<Instruction *, Instruction *> Duplicates;

  void FindUses(SmallVector<Instruction *, 16> Chain, Instruction *Current) {
    bool HasInstructionUser = false;
    for (Value::use_iterator UI = Current->use_begin(),
                             UE = Current->use_end();
         UI != UE; ++UI) {
      Instruction *User = dyn_cast<Instruction>(*UI);
      if (!User)
        continue;

      // Memory-related def-use graphs can cycle through an alloca (for
      // example alloca -> store -> load -> store). Stop this path when it
      // reaches an instruction already on the current chain.
      bool AlreadyOnPath = false;
      for (unsigned ChainIndex = 0; ChainIndex < Chain.size(); ++ChainIndex) {
        if (Chain[ChainIndex] == User) {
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
        for (unsigned I = 0; I < Chain.size(); ++I)
          errs() << "  " << *Chain[I] << "\n";
      }
    }
  }

  void CreateDuplicates(const SmallVector<Instruction *, 16> &Chain) {
    for (unsigned I = 0; I < Chain.size(); ++I) {
      Instruction *Original = Chain[I];
      LoadInst *Load = dyn_cast<LoadInst>(Original);
      bool IsSimpleLoad = Load && Load->isSimple();
      
      if (isa<AllocaInst>(Original) ||
          (Original->mayReadOrWriteMemory() && !IsSimpleLoad) ||
          Original->getType()->isVoidTy() || Duplicates.count(Original))
        continue;

      Instruction *Copy = Original->clone();

      if (Original->hasName())
        Copy->setName(Original->getName().str() + "_dmr");
      else
        Copy->setName("dmr_copy_" + std::to_string(NextCopyID++) + "_dmr");

      Copy->insertAfter(Original);
      Duplicates[Original] = Copy;
      if (DEBUG_MODE)
        errs() << "Created duplicate:\n  original:  " << *Original
               << "\n  duplicate: " << *Copy << "\n";
    }
  }

  void RepairDuplicateOperands() {
    for (DenseMap<Instruction *, Instruction *>::iterator I = Duplicates.begin(),
                                                          E = Duplicates.end();
         I != E; ++I) {
      Instruction *Copy = I->second;
      for (unsigned OperandIndex = 0;
           OperandIndex < Copy->getNumOperands(); ++OperandIndex) {
        Instruction *Operand =
            dyn_cast<Instruction>(Copy->getOperand(OperandIndex));
        if (!Operand)
          continue;

        DenseMap<Instruction *, Instruction *>::iterator Duplicate =
            Duplicates.find(Operand);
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

#ifdef LLFI_LEGACY_LLVM34

class DualModularRedundancyPass : public FunctionPass {
public:
  static char ID;
  DualModularRedundancyPass() : FunctionPass(ID) {}

  bool runOnFunction(Function &F) override { return Transformation.run(F); }

private:
  DMRTransformation Transformation;
};

char DualModularRedundancyPass::ID = 0;
RegisterPass<DualModularRedundancyPass> X(
    "dual-modular-redundancy", "Dual Modular Redundancy", false, false);

#else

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

#endif

} // namespace

#ifndef LLFI_LEGACY_LLVM34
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
#endif
