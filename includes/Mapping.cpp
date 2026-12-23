#include "Mapping.h"
#include "llvm/ADT/StringRef.h"

MachineCodeMapping LocationToMachineInstructions;
InstructionLatency InstructionToLatency;

std::string AssemblyLocationKey(StringRef Function, unsigned Line, unsigned Column)
{
    return Function.str() + ":" + std::to_string(Line) + ":" + std::to_string(Column);
}

void PrintLocationToMachineInstructions()
{
    for (const auto &Entry : LocationToMachineInstructions) {
        auto [Prefix, Column] = Entry.getKey().rsplit(':');
        auto [Function, Line] = Prefix.rsplit(':');
        errs() << "In " << Function << " at line " << Line << ", column " << Column << '\n';

        for (const auto &Instruction : Entry.getValue())
            errs() << '\t' << Instruction << '\n';

        errs() << '\n';
    }

}

ArrayRef<StringRef> GetAssemblyInstructions(StringRef Function, unsigned Line,
                                            unsigned Column)
{
    const std::string Key = AssemblyLocationKey(Function, Line, Column);
    auto It = LocationToMachineInstructions.find(Key);
    if (It == LocationToMachineInstructions.end())
        return {};
    return It->getValue();
}
