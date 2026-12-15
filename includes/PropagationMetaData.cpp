#include "PropagationMetaData.h"

#include "llvm/ADT/STLExtras.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/IR/DebugInfoMetadata.h"
#include <tuple>
using namespace llvm;


SmallVector<IndividualChains> AllChains;

void FillInstructionMetaData(const MapVector<Instruction *, std::array<Instruction *, 2>> &Copies) {

    for (const auto& [Inst,  _] : Copies){
        
        // 1. As every instruction comes in, make an entry for the "InstructionPropagationMetaData" struct
        PropagationMetaData MetaData;

        // 2. For the current instruction, figure out: ErrorPropagation, MaskedError, and NonBenignError 
        auto [ErrorPropagation, MaskedError, NonBenignError] =
            FillErrorPropagationData(Inst);

        MetaData.ErrorPropagation = ErrorPropagation;
        MetaData.MaskedError = MaskedError;
        MetaData.NonBenignError = NonBenignError;
        
        // 3. Get each instruction's latency 
        // auto NumberOfCycles = CalculateInstructionLatency(Inst);

        // errs() << Inst->getName() << " " << Inst->getOpcodeName() << " " << MetaData.ErrorPropagation << "\n";
        // Inst->print(errs());
        // errs() << "\n\n";

        // 4. Put the instruction into the proper chain & update MetaData's CummulativePropagation & 
        // CummulativeCycles fields
        AddToChain(Inst, MetaData);

        // errs() << *Inst << "\n";
    }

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
        {
            Value *ShiftedValue = Inst->getOperand(OperandToShift);

            auto *IntTy = dyn_cast<IntegerType>(ShiftedValue->getType());
            
            auto *ShiftAmount =
                dyn_cast<ConstantInt>(Inst->getOperand(ShiftByOperand));

            // if (IntTy && ShiftAmount) {
            //     errs() << "Shifting an i" << IntTy->getBitWidth()
            //         << " value by " << ShiftAmount->getZExtValue()
            //         << " bits\n";
            // }
            auto UnshiftedBits = IntTy->getBitWidth();
            auto ShiftedBits = ShiftAmount->getZExtValue();
            double MaskedError =
                static_cast<double>(ShiftAmount->getZExtValue()) /
                IntTy->getBitWidth();

            return {
                FullPropagation - MaskedError, 
                MaskedError, 
                FullPropagation - MaskedError
            };
            break;
        }
            
        
        case Instruction::Mul:
            break;

        case Instruction::LShr:
            break;

        case Instruction::Trunc:
            break;
        
        case Instruction::And:
            break;
        
        case Instruction::Or:
            break;
        
        case Instruction::Xor:
            break;

        case Instruction::ICmp:
            break;  
        
        case Instruction::FCmp:
            break;  

        case Instruction::SExt:
            break;

        default:
            // errs() << Inst->getName() << "\n";
            break;
    }
    
    return {FullPropagation, NoMasking, FullPropagation - NoMasking};
}

void AddToChain(const Instruction* Inst, PropagationMetaData MetaData){
    // Continue a chain only when this instruction directly consumes the
    // chain's last instruction. Otherwise, it starts a new chain.
    for (IndividualChains &Chain : AllChains) {
        if (Chain.empty())
            continue;

        auto Last = Chain.end();
        --Last;
        const Instruction *Previous = Last->first;

        bool UsesPrevious = false;
        for (const Use &Operand : Inst->operands()) {
            if (Operand.get() == Previous) {
                UsesPrevious = true;
                break;
            }
        }

        if (!UsesPrevious)
            continue;

        MetaData.CummulativePropagation =
            Last->second.CummulativePropagation * MetaData.ErrorPropagation;
        MetaData.CummulativeCycles =
            Last->second.CummulativeCycles + MetaData.NumberOfCycles;
        Chain[Inst] = MetaData;
        return;
    }

    // No existing chain ends at a value used by Inst, so start one here.
    MetaData.CummulativePropagation = MetaData.ErrorPropagation;
    MetaData.CummulativeCycles = MetaData.NumberOfCycles;
    AllChains.emplace_back();
    AllChains.back()[Inst] = MetaData;
}
