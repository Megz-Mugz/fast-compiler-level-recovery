#pragma once

#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/MapVector.h"
#include "llvm/IR/Instruction.h"
#include "llvm/ADT/SmallVector.h"

#include <array>

using namespace llvm;

using ErrorPropagationPercentage = double;
using MaskedErrorPercentage = double;
using NonBenignPercentage = double;

using ErrorPropagationData = std::tuple<ErrorPropagationPercentage, MaskedErrorPercentage, NonBenignPercentage>;

struct PropagationMetaData {
    // Error Propagation 
    double ErrorPropagation = 0.0;
    double MaskedError = 0.0;
    double NonBenignError = 0.0;
    double CummulativePropagation = 0.0;

    // Performance estimates, in cycles
    double NumberOfCycles = 0.0;
    double CummulativeCycles = 0.0;

    // Purely for book keeping
    std::string Name = "";
};

struct ChainMetaData {
    double CummulativePropagation = 0.0;
    double NumberOfCycles = 0.0;
    SmallVector<DenseMap<const Instruction *, PropagationMetaData>> Instructions;
};

extern DenseMap<const Instruction *, PropagationMetaData> InstructionMetaData;

extern SmallVector<ChainMetaData *, 128> Chains;

// Log when the current instruction uses the immediately preceding instruction.
void FillInstructionMetaData(const MapVector<Instruction *, std::array<Instruction *, 2>> &Copies);

std::tuple<ErrorPropagationPercentage, MaskedErrorPercentage, NonBenignPercentage> FillErrorPropagationData(const Instruction* Inst);