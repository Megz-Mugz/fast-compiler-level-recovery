#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/DenseSet.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/IR/Function.h"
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

const bool DEBUG_MODE = true;

class TMRTransformation {
public:
  bool run(Function &F) {
    
    // if function is just name & signature, but no body, we don't have anything to work on
    if (F.isDeclaration()) return false;

    errs() << "Working on Function: " << F.getName() << " \n";

    // Discover the same leaf-ending def-use paths as the original DMR pass.
    for (BasicBlock &BB : F) {
      for (Instruction &I : BB) {
        errs() << "Working on BB: " << BB.getName() << " \n";
        // Each instruction starts as a definitition
        Instruction *Def = &I;
        // Every instruction starts a new chain
        SmallVector<Instruction *, 16> Chain;
        
        // skip non-SSA producing instructions (void calls, ret, store)
        if (Def->getType()->isVoidTy())
          continue;
        
        // Add current instruction to chain, and find all users
        Chain.push_back(Def);
        FindUses(Chain, Def);
      }
    }

    return true;
  }

private:
  unsigned NextCopyID;
  SmallVector<SmallVector<Instruction *, 16>, 64> Chains;
  DenseMap<Instruction *, Instruction *> Duplicates;
  DenseSet<Instruction *> InstrumentedComparisons;

  void FindUses(SmallVector<Instruction *, 16> Chain, 
    Instruction* CurrentInstruction){

      // we assume that every instruction has 0 users until proven otherwise
      bool HasUsers = false;
      errs() << "Users for: " << *CurrentInstruction << "\n";
      for (Use &Use : CurrentInstruction->uses()){
        Instruction *User = dyn_cast<Instruction>(Use.getUser());
        if (!User) continue;
        
        // the defined value has users at this stage
        HasUsers = true;
        
        errs() << *User << "\n";
      }

      if (!HasUsers){
        errs() << "\t No Users found :(" << "\n"; 
      }

      errs() << "------------" << "\n";
  }
};

// Pipeline placeholder. Implement the TMR transformation here when ready.
class TripleModularRedundancyPass
    : public PassInfoMixin<TripleModularRedundancyPass> {
public:
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &) {
    return Transformation.run(F) ? PreservedAnalyses::none()
                                 :  PreservedAnalyses::all();
  }
private:
  TMRTransformation Transformation;
};

} // namespace

// `opt` finds this entry point when it loads the shared library.
extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {
      LLVM_PLUGIN_API_VERSION,
      "TripleModularRedundancy",
      LLVM_VERSION_STRING,
      [](PassBuilder &PB) {
        PB.registerPipelineParsingCallback(
            [](StringRef Name, FunctionPassManager &FPM,
               ArrayRef<PassBuilder::PipelineElement>) {
              if (Name != "triple-modular-redundancy")
                return false;

              FPM.addPass(TripleModularRedundancyPass());
              return true;
            });
      }};
}
