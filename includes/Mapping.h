#pragma once

#include "llvm/ADT/ArrayRef.h"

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

#include <cstddef>
#include <cstdlib>
#include <memory>
#include <utility>
#include <string>
#include <optional>
#include <tuple>

using namespace llvm;

// Declare LocationToMachineInstructions in this file, initialized in .cpp file

// Function:Line:Col --> [instruction1, instruction2, instruction3]
using MachineCodeMapping = StringMap<SmallVector<StringRef>>;

using DispatchCycle = size_t;
using RetiredCycle = size_t;
using TimeInFlight = size_t;
using Visited = bool;

using InstructionLatency =
    StringMap<SmallVector<std::tuple<DispatchCycle, RetiredCycle, TimeInFlight, Visited>>>;

extern MachineCodeMapping LocationToMachineInstructions;
extern InstructionLatency InstructionToLatency;

std::string AssemblyLocationKey(StringRef Function, unsigned Line, unsigned Column);

void PrintLocationToMachineInstructions();

// Valid until the next assembly-mapping run. Empty if the location is absent.
ArrayRef<StringRef> GetAssemblyInstructions(StringRef Function, unsigned Line,
                                            unsigned Column);
