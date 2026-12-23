#include "Mapping.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/LineIterator.h"
#include "llvm/Support/MemoryBuffer.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Support/Program.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/StringExtras.h"
#include "llvm/ADT/StringRef.h"
#include "llvm/Support/FormatVariadic.h"

#include <cstdlib>
#include <memory>
#include <utility>
#include <string>
#include <optional>

using namespace llvm;

namespace {

class MCATiming : public PassInfoMixin<MCATiming> {
public:
    PreservedAnalyses run(Module &M, ModuleAnalysisManager &MAM) {


        InstructionToLatency.clear();

        // 1. Generate Timeline.txt file
        if (GenerateTimelineFile(M) != 0) {
            M.getContext().emitError("Failed to generate timeline.txt");
            return PreservedAnalyses::all();
        }

        // 2. get rid of everything below: Average Wait times (based on the timeline view):
        CreateMapping();

        // PrintLocationToMachineInstructions();

        // errs() << LocationToMachineInstructions.size() << "\n";

        return PreservedAnalyses::all();
    }

private:

    int GenerateTimelineFile(Module &M) {

        // Check for llvm-mca
        ErrorOr<std::string> MCAPath = sys::findProgramByName("llvm-mca");
        if (!MCAPath) {
            errs() << "Error: Could not find 'llvm-mca' in PATH.\n";
            return 1;
        }

        auto BashPath = sys::findProgramByName("bash");
        if (!BashPath) {
            errs() << "Error: Could not find 'bash' in PATH.\n";
            return 1;
        }

        const char *Base = std::getenv("FCLR_MAPPING_BASE");
        const std::string Assembly = Base ? std::string(Base) + ".s"
                                          : "basicmath_rohan_test.s";

        // Pass paths as positional arguments so Bash treats them as data.
        // LLVM may append "(based on the timeline view)" to the wait heading.
        const StringRef Command = R"(
            grep -E '^[[:space:]]+[a-zA-Z][a-zA-Z0-9]*[[:space:]]' -- "$1" |
            "$2" -mtriple=x86_64 -mcpu=skylake -iterations=1 \
                 -timeline -timeline-max-cycles=0 |
            sed -n '/^Timeline view:/,/^Average Wait times/{/^Average Wait times/!p}' > timeline.txt
        )";
        SmallVector<StringRef, 8> Args = {
            "bash", "-o", "pipefail", "-c", Command, "bash", Assembly, *MCAPath
        };

        std::string ErrMsg;
        int Result = sys::ExecuteAndWait(*BashPath, Args, std::nullopt, {},
                                         0, 0, &ErrMsg);
        if (Result != 0) {
            errs() << "Timeline pipeline failed for " << M.getModuleIdentifier()
                   << " (exit code " << Result << ") " << ErrMsg << "\n";
            return 1;
        }

        return 0;
    }

    void CreateMapping(){
        auto FileOrErr = MemoryBuffer::getFile("timeline.txt");
        if (!FileOrErr) {
            errs() << "Error reading " << "timeline.txt" << ": "
                << FileOrErr.getError().message() << "\n";
            return;
        }

        static std::unique_ptr<MemoryBuffer> TimelineBuffer;
        TimelineBuffer = std::move(*FileOrErr);

        // Iterate through each line in the .s file
        line_iterator LI(*TimelineBuffer, /*SkipBlanks=*/false);
        int LineCount = 0;


        while (!LI.is_at_end()){
            StringRef Line = *LI;
            
            // 3. every line starting with a '[' we find the index of the first "D" (dispatch)
            // & first "R" (retired)
            // - calculate difference between the two (R - D)
            SmallVector<StringRef, 8> Tokens;
            SplitString(Line, Tokens);

            // take until you read 

            if (Line.starts_with('[')) {
                size_t Dispatch = Line.find('D');
                size_t Retired = Line.find('R');

                if (Dispatch != StringRef::npos &&
                    Retired != StringRef::npos &&
                    Retired >= Dispatch) {

                    size_t TimeInFlight = Retired - Dispatch;

                    // Extract assembly instruction
                    StringRef AssemblyInstruction =
                        Line.drop_front(Retired + 1).ltrim(". \t");

                    // Convert character positions to cycle numbers
                    Dispatch -= 10;
                    Retired -= 10;

                    // errs() << "=================\n";
                    // errs() << "Instruction: " << AssemblyInstruction << "\n";
                    // errs() << "Dispatch: " << Dispatch << "\n";
                    // errs() << "Retired: " << Retired << "\n";
                    // errs() << "Time in flight: " << TimeInFlight << "\n";
                    // errs() << "=================\n\n";

                    InstructionToLatency[AssemblyInstruction].emplace_back(
                        Dispatch, Retired, TimeInFlight, false);
                }


            }

            ++LI;
        }




        // 4. skip over all dots until we get to the assembly instruction

        // 5. Map the assembly instruction to the following tuple (dispatch, retired, time-in-flight)
    }
};

}

extern "C" LLVM_ATTRIBUTE_WEAK
PassPluginLibraryInfo llvmGetPassPluginInfo() {
    return {
        LLVM_PLUGIN_API_VERSION,
        "MCATiming",
        LLVM_VERSION_STRING,
        [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name,
                   ModulePassManager &MPM,
                   ArrayRef<PassBuilder::PipelineElement>) {

                    if (Name == "mca-timing") {
                        MPM.addPass(MCATiming());
                        return true;
                    }

                    return false;
                }
            );
        }
    };
}