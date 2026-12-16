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

using ErrorPropagationData = std::tuple<ErrorPropagationPercentage, 
                                MaskedErrorPercentage, 
                                NonBenignPercentage>;

constexpr ErrorPropagationPercentage FullPropagation = 1;
constexpr MaskedErrorPercentage NoMasking = 0;

constexpr size_t OperandToShift = 0;
constexpr size_t ShiftByOperand = 1;

constexpr size_t OriginalBits = 0;
constexpr size_t TruncateToOperand = 1;

constexpr size_t BottomNumber = 1;

inline constexpr double NOTSET = -1;

/*
    Error Propagation & cycles for each instruction
*/
struct PropagationMetaData {
    // Error Propagation 
    double ErrorPropagation = 0.0;
    double MaskedError = 0.0;
    double NonBenignError = 0.0;

    // Performance estimates, in cycles
    double NumberOfCycles = 0.0;

    // Cummulative Propagation
    double CummulativeErrorPropagation = NOTSET;
    double CummulativeCycles = NOTSET;
};

// Maps all Instructions within a chain (in order) 
// to their annotated propagation meta data.
// Think of this as an ordered map
using IndividualChains =
    MapVector<const Instruction *, PropagationMetaData>;

// Storage of all chains in order they appear. 
extern SmallVector<IndividualChains> AllChains;

// Log when the current instruction uses the immediately preceding instruction.
void FillInstructionMetaData(const MapVector<Instruction *, std::array<Instruction *, 2>> &Copies);

ErrorPropagationData FillErrorPropagationData(const Instruction* Inst);

void AddToChain(const Instruction* Inst, PropagationMetaData MetaData);

void UpdateCummulativePropagation();
