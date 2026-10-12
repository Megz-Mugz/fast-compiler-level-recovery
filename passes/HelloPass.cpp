#include "llvm/IR/Function.h"
#include "llvm/IR/InstrTypes.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

namespace {

// A function pass runs once for every function in the input module. This pass
// only observes IR, so it reports that every analysis result is still valid.
class HelloPass : public PassInfoMixin<HelloPass> {
public:
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &) {
    if (F.isDeclaration())
      return PreservedAnalyses::all();

    unsigned InstructionCount = 0;
    unsigned CallCount = 0;

    for (BasicBlock &BB : F) {
      InstructionCount += BB.size();
      for (Instruction &I : BB) {
        if (isa<CallBase>(I))
          ++CallCount;
      }
    }

    errs() << "[hello-pass] function @ rohan is here" << F.getName() << " has "
           << F.size() << " basic block(s), " << InstructionCount
           << " instruction(s), and " << CallCount << " call(s)\n";

    // Change this to PreservedAnalyses::none() once the pass modifies IR.
    return PreservedAnalyses::all();
  }
};

} // namespace

// `opt` finds this entry point when it loads the shared library.
extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {
      LLVM_PLUGIN_API_VERSION,
      "HelloPass",
      LLVM_VERSION_STRING,
      [](PassBuilder &PB) {
        PB.registerPipelineParsingCallback(
            [](StringRef Name, FunctionPassManager &FPM,
               ArrayRef<PassBuilder::PipelineElement>) {
              if (Name != "hello-pass" &&
                  Name != "dual-modular-redundancy")
                return false;

              FPM.addPass(HelloPass());
              return true;
            });
      }};
}
