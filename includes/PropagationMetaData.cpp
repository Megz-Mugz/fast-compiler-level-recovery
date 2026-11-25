#include "PropagationMetaData.h"

#include "llvm/ADT/STLExtras.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/Support/raw_ostream.h"
using namespace llvm;

DenseMap<const Instruction *, PropagationMetaData> InstructionMetaData;

void FillInstructionMetaData(llvm::Instruction *CurrentInstruction) {

    Instruction *PreviousInstruction = CurrentInstruction->getPrevNode();
    
    // If the current instruction is part of teh previous instruction's users, update it accordingly
    if (PreviousInstruction &&
        is_contained(PreviousInstruction->users(), CurrentInstruction)) {
        errs() << PreviousInstruction->getName() << "\n";
    
    // Starting new chain
    } else {
        
        /**


            . make entry in "InstructionMetaData" (DenseMap):
            {CurrentInstruction --> PropagationMetaData} 
        */
    }
}
