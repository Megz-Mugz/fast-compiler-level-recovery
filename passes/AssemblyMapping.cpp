#include "llvm/IR/Module.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/LineIterator.h"
#include "llvm/Support/MemoryBuffer.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Support/Program.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/StringMap.h"
#include "llvm/ADT/StringExtras.h"
#include "llvm/ADT/StringRef.h"
#include "llvm/Support/FormatVariadic.h"

#include <cstdlib>
#include <string>

using namespace llvm;

namespace {

class AssemblyMapping : public PassInfoMixin<AssemblyMapping> {
    StringMap<SmallVector<std::string>> LocationToMachineInstructions;

public:
    PreservedAnalyses run(Module &M, ModuleAnalysisManager &MAM) {

        const char *Base = std::getenv("FCLR_MAPPING_BASE");
        const char *Level = std::getenv("FCLR_MAPPING_OPT_LEVEL");
        const std::string Prefix = Base ? Base : "build/assembly_mapping";
        const std::string Assembly = Prefix + ".s";
        const std::string OptFlag = std::string("-") + (Level ? Level : "O2");
        if (GenerateMachineCodeFile(M, Prefix + ".ll", Assembly, OptFlag) != 0)
            return PreservedAnalyses::all();

        
        LocationToMachineInstructions.clear();
        CreateMapping(Assembly);

        for (const auto &Entry : LocationToMachineInstructions) {
            // Get the line, column, and is_stmt out of key
            auto [Line, RestOfLine] = Entry.getKey().split(':');
            auto [Column, IsStmt] = RestOfLine.split(':');


            errs() << "At line " << Line << ", column " << Column;
            if (!IsStmt.empty())
                errs() << ", is_stmt " << IsStmt;
            errs() << '\n';
            for (const auto &Instruction : Entry.getValue())
                errs() << '\t' << Instruction << '\n';
            errs() << '\n';
        }


        return PreservedAnalyses::all();
    }

private:
    int GenerateMachineCodeFile(Module &M, StringRef InputFilename,
                                StringRef Assembly, StringRef OptFlag) {
        ErrorOr<std::string> LlcPath = sys::findProgramByName("llc");
        if (!LlcPath) {
            errs() << "Error: Could not find 'llc' in PATH.\n";
            return 1;
        } 

        // opt has not written its output IR yet. Serialize the module currently
        // being processed so llc sees the same IR as this pass.
        {
            std::error_code EC;
            raw_fd_ostream OS(InputFilename, EC);
            if (EC) {
                errs() << "Error writing " << InputFilename << ": "
                       << EC.message() << "\n";
                return 1;
            }
            M.print(OS, nullptr);
        }

        // Construct the argument list (Args[0] must be the program name).
        SmallVector<StringRef, 10> Args = {
            "llc",
            OptFlag,
            "-mtriple=x86_64-unknown-linux-gnu",
            "-mcpu=skylake",
            "-basic-block-sections=all",
            InputFilename,
            "-o",
            Assembly
        };

        std::string ErrMsg;
        bool ExecutionFailed = false;

        // 3. Execute 'llc' and wait for completion
        int Result = sys::ExecuteAndWait(
            *LlcPath,
            Args,
            /*Env=*/std::nullopt,
            /*Redirects=*/{},
            /*SecondsToWait=*/0,
            /*MemoryLimit=*/0,
            &ErrMsg,
            &ExecutionFailed
        );

        if (ExecutionFailed || Result != 0) {
            errs() << "llc execution failed (exit code " << Result << "): "
                << ErrMsg << "\n";
        }

        return Result;
    }

    void CreateMapping(StringRef Filename) {

        auto FileOrErr = MemoryBuffer::getFile(Filename);
        if (!FileOrErr) {
            errs() << "Error reading " << Filename << ": "
                << FileOrErr.getError().message() << "\n";
            return;
        }

        MemoryBuffer &Buffer = **FileOrErr;

        // Iterate through each line in the .s file
        line_iterator LI(Buffer, /*SkipBlanks=*/false);
        int LineCount = 0;

        while (!LI.is_at_end()) {
            StringRef Line = *LI;
            StringRef Trimmed = Line.trim();

            // Only work with potential IR mapping lines
            if (!Trimmed.starts_with(".loc")) {
                ++LI;
                ++LineCount;
                continue;
            }

            SmallVector<StringRef, 8> Tokens;
            SplitString(Trimmed, Tokens);
            
            // Guard rail for next few lines
            if (Tokens.size() < 4 || Tokens[0] != ".loc") {
                ++LI;
                ++LineCount;
                continue;
            }

            StringRef LineNum = Tokens[2];
            StringRef ColNum = Tokens[3];
            StringRef IsStmt = "";

            for (size_t I = 4; I + 1 < Tokens.size() && Tokens[I] != "#"; ++I) {
                if (Tokens[I] == "is_stmt") {
                    IsStmt = Tokens[I + 1];
                    break;
                }
            }
            std::string Key = (LineNum + ":" + ColNum + ":" + IsStmt).str();


            // Move to the lines following this .loc directive.
            ++LI;
            ++LineCount;

            size_t MachineInstructionCount{0};
            while (!LI.is_at_end()) {
                
                // Reference to the line
                StringRef InstructionLine = (*LI).trim();

                // Stop when the next source location begins.
                if (InstructionLine.starts_with(".loc"))
                    break;

                // Ignore directives, comments, and labels.
                if (!InstructionLine.empty() &&
                    !InstructionLine.split('#').first.rtrim().ends_with(":") &&
                    !InstructionLine.starts_with("#") &&
                    !InstructionLine.starts_with(".") &&
                    !InstructionLine.starts_with("L")) {
                    
                    MachineInstructionCount++;

                    // Remove any comments on the machine code line
                    auto CleanedInstructionLine = InstructionLine.take_until([](char C) { return C == '#'; }).trim();
            
                    LocationToMachineInstructions[Key].push_back(CleanedInstructionLine.str());
                    // errs() << "Found: " << InstructionLine << "\n";
                }

                ++LI;
                ++LineCount;
            }

            // errs() << "Location " << LineNum << ":" << ColNum
            //     << " has " << MachineInstructionCount
            //     << " machine instructions\n";

        }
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
