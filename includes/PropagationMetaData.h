#pragma once

#include "llvm/ADT/DenseMap.h"
#include "llvm/IR/Instruction.h"

using namespace llvm;

extern DenseMap<const llvm::Instruction *, PropagationMetaData> InstructionMetaData;

struct PropagationMetaData {
    double ErrorPropagation = 0.0;
    double MaskedError = 0.0;
    double NonBenignError = 0.0;
    double CummulativePropagation = 0.0;

    // Performance estimates, in cycles
    double NumberOfCycles = 0.0;
    double CummulativeCycles = 0.0;
};



// Log when the current instruction uses the immediately preceding instruction.
void FillInstructionMetaData(llvm::Instruction *CurrentInstruction);
