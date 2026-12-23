#include "Mapping.h"
#include "llvm/ADT/StringRef.h"

MachineCodeMapping LocationToMachineInstructions;
InstructionLatency InstructionToLatency;

void PrintLocationToMachineInstructions()
{
    for (const auto &Entry : LocationToMachineInstructions) {
        auto [Line, Column] = Entry.getKey().split(':');
        errs() << "At line " << Line << ", column " << Column << '\n';

        for (const auto &Instruction : Entry.getValue())
            errs() << '\t' << Instruction << '\n';

        errs() << '\n';
    }

}

ArrayRef<StringRef> GetAssemblyInstructions(unsigned Line, unsigned Column)
{
    const std::string Key = std::to_string(Line) + ":" + std::to_string(Column);
    auto It = LocationToMachineInstructions.find(Key);
    if (It == LocationToMachineInstructions.end())
        return {};
    return It->getValue();
}
