#include "PropagationMetaData.h"

#include "llvm/ADT/STLExtras.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/Support/raw_ostream.h"
#include <tuple>
using namespace llvm;

extern DenseMap<const Instruction *, PropagationMetaData> InstructionMetaData;

/*
    TODO later on, you will need to figure out how to do teh maping between LLVM ir instructions & llvm mca

    Error propagation rules (TRIDENT Style):

    only pay special attention if the instructoin is teh following:

    lshr, shl, truc, and, or, icmp, xor, mul

    add more rules later

*/
void FillInstructionMetaData(const MapVector<Instruction *, std::array<Instruction *, 2>> &Copies) {

    for (const auto& [Inst,  _] : Copies){
        /*
            Now we need to figure out the cummulative propagation data, let's focus on fault propagation first
            (CummulativePropagation) 

            determine if this instruction has any users that we've already seen in InstructionMetaData
                - can use "is_contained"
            if it does have users we've already seen, add it to it's chain's "Instructions" vector
            then, do the necessary math to update CummulativePropagation

            if it does not, that indicates this instruction is the start of a new chain
                - Create a new chain struct "ChainMetaData"
                - add this current instruction with it's "InstructionPropagationMetaData" to the vector 
        */

        // 1. As every instruction comes in, make an entry for the "InstructionPropagationMetaData" struct
        PropagationMetaData MetaData();

        // 2. For the current instruction, figure out: ErrorPropagation, MaskedError, and NonBenignError 
        auto [ErrorPropagation, MaskedError, NonBenignError] = FillErrorPropagationData(Inst);
        

        // errs() << *Inst << "\n";

        /*
            at the end, go through all "Chains" and if their "CummulativePropagation" or "NumberOfCycles" is 0, 
            update it w/ "CummulativePropagation" and "CummulativeCycles" from the last instruction in 
            "Instructions" belonging to ChainMetaData
        */
    }


    errs() << "============================\n";
}

/*
    only pay special attention if the instructoin is teh following:

    lshr, shl, truc, and, or, icmp, xor, mul

    add more rules later

*/
ErrorPropagationData FillErrorPropagationData(const Instruction* Inst){
    // errs() << Inst->getOpcode() << "\n";

    switch(Inst->getOpcode()){
        
        case Instruction::Shl:
            errs() << "INSIDE SHL\n";
            for (size_t i{}; i < Inst->getNumOperands(); ++i){
                const auto Operand = Inst->getOperand(i);
                errs() << "Operand " << i << ": " << *Operand << "\n";
            }
            break;

        case Instruction::Mul:
            errs() << "you are in mul\n";
            break;

        case Instruction::LShr:
            errs() << "INSIDE LSHL\n";
            for (const Value *Op : Inst->operands()){
                Op->print(llvm::errs());
            }
            break;

        case Instruction::Trunc:
            errs() << "you are in trunc\n";
            break;
        
        case Instruction::And:
            errs() << "you are in and\n";
            break;
        
        case Instruction::Or:
            errs() << "you are in or\n";
            break;
        
        case Instruction::Xor:
            errs() << "you are in xor\n";
            break;

        case Instruction::ICmp:
            errs() << "you are in icmp\n";
            break;  
        
        case Instruction::FCmp:
            errs() << "you are in fcmp\n";
            break;  

        default:
            return {1, 0, 1};
    }
    errs() << "returned this here\n";
    return {1, 0, 1};
}