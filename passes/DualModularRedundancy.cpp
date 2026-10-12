#include "llvm/IR/Function.h"
#include "llvm/IR/InstrTypes.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

namespace {

// Starter function pass copied from HelloPass. It currently reports function
// statistics; the redundancy transformation can be implemented here.
class DualModularRedundancyPass
    : public PassInfoMixin<DualModularRedundancyPass> {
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

    errs() << "[dual-modular-redundancy] function @" << F.getName()
           << " has " << F.size() << " basic block(s), " << InstructionCount
           << " instruction(s), and " << CallCount << " call(s)\n";

    return PreservedAnalyses::all();
  }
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
