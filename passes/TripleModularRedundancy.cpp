#include "llvm/IR/Function.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"

using namespace llvm;

namespace {

// Pipeline placeholder. Implement the TMR transformation here when ready.
class TripleModularRedundancyPass
    : public PassInfoMixin<TripleModularRedundancyPass> {
public:
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &) {
    (void)F;
    return PreservedAnalyses::all();
  }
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
