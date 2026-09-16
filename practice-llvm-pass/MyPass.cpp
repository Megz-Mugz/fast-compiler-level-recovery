#include "llvm/IR/Function.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/IR/CFG.h"

using namespace llvm;

namespace {

struct MyPass : public PassInfoMixin<MyPass> {
  // Report functions even when -O0 gives them the optnone attribute.
  static bool isRequired() { return true; }

  PreservedAnalyses run(Function &F, FunctionAnalysisManager &AM) {

    for (BasicBlock &BB : F){
        if (BB.getTerminator()->getNumSuccessors() <= 0) continue;

        errs() << "Basic block: ";
        BB.printAsOperand(errs(), false);
        errs() << "\n";

        for (BasicBlock *Succ : successors(&BB)) {
            // Process your successor basic block here
            errs() << "Successor: ";
            Succ->printAsOperand(errs(), false);
            errs() << "\n";
        }

        errs() << "\n";
    }

    return PreservedAnalyses::all();
  }
};

} // namespace

extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {
    LLVM_PLUGIN_API_VERSION,
    "MyPass",
    LLVM_VERSION_STRING,
    [](PassBuilder &PB) {
      PB.registerPipelineParsingCallback(
        [](StringRef Name, FunctionPassManager &FPM,
           ArrayRef<PassBuilder::PipelineElement>) {
          if (Name == "my-pass") {
            FPM.addPass(MyPass());
            return true;
          }
          return false;
        });
    }
  };
}
