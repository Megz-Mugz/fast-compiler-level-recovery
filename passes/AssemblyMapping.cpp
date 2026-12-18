#include "llvm/IR/Module.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

namespace {

class AssemblyMapping : public PassInfoMixin<AssemblyMapping> {
public:
    PreservedAnalyses run(Module &M, ModuleAnalysisManager &MAM) {
        errs() << "Rohan Mengle was here in assembly mapping!\n";

        return PreservedAnalyses::all();
    }
};

}

extern "C" LLVM_ATTRIBUTE_WEAK
PassPluginLibraryInfo llvmGetPassPluginInfo() {
    return {
        LLVM_PLUGIN_API_VERSION,
        "AssemblyMapping",
        LLVM_VERSION_STRING,
        [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name,
                   ModulePassManager &MPM,
                   ArrayRef<PassBuilder::PipelineElement>) {

                    if (Name == "assembly-mapping") {
                        MPM.addPass(AssemblyMapping());
                        return true;
                    }

                    return false;
                }
            );
        }
    };
}