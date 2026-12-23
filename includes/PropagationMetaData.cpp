#include "PropagationMetaData.h"
#include "Mapping.h"

#include "llvm/ADT/STLExtras.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/IR/DebugInfoMetadata.h"
#include "llvm/Support/Format.h"
#include "llvm/ADT/StringRef.h"

#include <tuple>
using namespace llvm;


SmallVector<IndividualChains> AllChains;

void FillInstructionMetaData(ArrayRef<Instruction *> Candidates) {
    for (Instruction *Inst : Candidates) {
        
        // 1. As every instruction comes in, make an entry for the "InstructionPropagationMetaData" struct
        PropagationMetaData MetaData;

        // 2. For the current instruction, figure out: ErrorPropagation, MaskedError, and NonBenignError 
        auto [ErrorPropagation, MaskedError, NonBenignError] =
            FillErrorPropagationData(Inst);

        MetaData.ErrorPropagation = ErrorPropagation;
        MetaData.MaskedError = MaskedError;
        MetaData.NonBenignError = NonBenignError;
        
        // 3. Get each instruction's latency (Focus on this later)
        // auto NumberOfCycles = CalculateInstructionLatency(Inst);

        // print the Inst dbg
        // errs() << "=================\n";
        // TODO here, you want to check if the IR instruction funcName, line no, 
        // and col name have alr been checked. this will establish proper mappings
        if (DebugLoc DL = Inst->getDebugLoc()) {
            auto AssemblyInstructions = GetAssemblyInstructions(
                Inst->getFunction()->getName(), DL.getLine(), DL.getCol());
            errs() << "Instruction: " << *Inst << "\n";
            
            if (!AssemblyInstructions.empty()){
                for (StringRef Assembly : AssemblyInstructions){
                    bool isDuplicate = true;
                    for (auto& [Dispatch, Retire, InFlight, Visited] : InstructionToLatency[Assembly]){
                        if (Visited) continue;
                        isDuplicate = false;
                        errs() << "Assembly: " << Assembly << "\n";
                        errs() << "Has a total latency of: " << InFlight << "\n";
                        Visited = true;
                        break; // Only check the first occurrence
                        errs() << "\n";
                    }

                    errs() << (isDuplicate ? "is a duplicate" : "") << "\n";
                }
            } else {
                errs() << "No corresponding assembly instructions\n";

            }
            // errs() << "File: " << DL->getFilename() << "\n";
        } else {
            errs() << "No debug location\n";
        }
        errs() << "\n\n\n";

        // llvm-mca

        // 4. Put the instruction into the proper chain 
        AddToChain(Inst, MetaData);

        // errs() << *Inst << "\n";
    }

    // 5. For every chain that's propagation is not set, update it's CummulativeErrorPropagation and CummulativeCycles
    UpdateCummulativePropagation();
}

/*
    only pay special attention if the instructoin is teh following:

    lshr, shl, truc, and, or, icmp, mul

    TODO add more rules later, especially for floating point IR

*/
ErrorPropagationData FillErrorPropagationData(const Instruction* Inst){
    // errs() << Inst->getOpcode() << "\n";

    switch(Inst->getOpcode()){
        
        case Instruction::Shl: 
        {
            // Get the data type of the value we will apply a shift to
            // Maybe i64 or i32 
            auto *IntTy =
                dyn_cast<IntegerType>(Inst->getOperand(OperandToShift)->getType());
            
            // Get the number of bits we are shifting by (i.e whole integer number)
            auto *ShiftAmount =
                dyn_cast<ConstantInt>(Inst->getOperand(ShiftByOperand));
            
            // Guard rail for runtime casts
            if (!IntTy || !ShiftAmount) break;
            
            // Calculate masked error using numbers above
            double MaskedError =
                static_cast<double>(ShiftAmount->getZExtValue()) /
                IntTy->getBitWidth();

            return {
                .ErrorPropagation = FullPropagation - MaskedError,
                .MaskedError = MaskedError,
                .NonBenignError = FullPropagation - MaskedError
            };
            break;
        }

        case Instruction::LShr:
        case Instruction::AShr:
        {
            // Get the data type of the value we will apply a shift to
            auto *IntTy =
                dyn_cast<IntegerType>(Inst->getOperand(OperandToShift)->getType());
            
            // Get the number of bits we are shifting by
            auto *ShiftAmount =
                dyn_cast<ConstantInt>(Inst->getOperand(ShiftByOperand));
            
            // Guard rail for runtime casts
            if (!IntTy || !ShiftAmount) break;
            
            // errs() << "Now dividing " << static_cast<double>(ShiftAmount->getZExtValue()) << " by " << IntTy->getBitWidth() << "\n";
            
            double MaskedError =
                static_cast<double>(ShiftAmount->getZExtValue()) /
                IntTy->getBitWidth();

            return {
                .ErrorPropagation = FullPropagation - MaskedError,
                .MaskedError = MaskedError,
                .NonBenignError = FullPropagation - MaskedError
            };
            
            break;
        }

        case Instruction::Trunc:
        case Instruction::FPTrunc:
        {
            // errs() << "Trunc!" << "\n";

            auto OriginalNumBits = Inst->getOperand(OriginalBits)->getType()->getScalarSizeInBits();
            auto TruncToBits = Inst->getType()->getScalarSizeInBits();

            if (!OriginalNumBits || !TruncToBits) break;
            
            // Truncating from 64 bits to 32 bits means the 32 signigicant bits are negligible

            auto NegligibleBits = static_cast<double>(OriginalNumBits) - TruncToBits;

            return {
                .ErrorPropagation = (FullPropagation - (NegligibleBits / OriginalNumBits)) , 
                .MaskedError = NegligibleBits / OriginalNumBits, 
                .NonBenignError = (FullPropagation - (NegligibleBits / OriginalNumBits))
            };
            
            break;
        }
        
        case Instruction::And:
        {
            // errs() << *Inst << "\n";

            // cacluate how many 0s are in the bottom number, these represent negligible bits
            auto BottomNumberValue = dyn_cast<ConstantInt>(Inst->getOperand(BottomNumber));

            if (!BottomNumberValue) break;

            auto TotalBits = BottomNumberValue->getBitWidth();
            auto TotalOnes = BottomNumberValue->getValue().popcount();
            auto TotalZeros = BottomNumberValue->getBitWidth() - TotalOnes;

            // errs() << "--------\n";
            // errs() << "Total Bits: " << TotalBits << "\n";
            // errs() << "Ones: " << TotalOnes << "\n";
            // errs() << "Zeros: " << TotalZeros << "\n";
            // errs() << "--------\n";

            auto MaskedError = static_cast<double>(TotalZeros) / TotalBits;

            return {
                .ErrorPropagation = FullPropagation - MaskedError, 
                .MaskedError = MaskedError, 
                .NonBenignError = FullPropagation - MaskedError
            };
            break;
        }
            
        
        case Instruction::Or:
        {
            // errs() << "Or Inst: " <<  *Inst << "\n";

            // cacluate how many 0s are in the bottom number, these represent negligible bits
            auto BottomNumberValue = dyn_cast<ConstantInt>(Inst->getOperand(BottomNumber));

            if (!BottomNumberValue) break;
            

            auto TotalBits = BottomNumberValue->getBitWidth();
            auto TotalOnes = BottomNumberValue->getValue().popcount();
            auto TotalZeros = BottomNumberValue->getBitWidth() - TotalOnes;

            auto MaskedError = static_cast<double>(TotalOnes) / TotalBits;

            return {
                .ErrorPropagation = FullPropagation - MaskedError, 
                .MaskedError = MaskedError, 
                .NonBenignError = FullPropagation - MaskedError
            };
            break;
        }

        // TODO think more about this
        case Instruction::ICmp:
        {
            // errs() << "Icmp inst: " << *Inst << "\n";

            // in order to continue beyond this point, you must
            // know the value of the second operand at compile time (must be a constant)

            // question we are asking, given how many flipped bits would mess up the end 
            // result given the signedness of the cmp

            // if it's "eq" then all i32/64 bits are vulnerable

            // for anything else, 

            break;  
        }
        

        default:
            // errs() << Inst->getName() << "\n";
            break;
    }
    
    return 
    {
        .ErrorPropagation = FullPropagation,
        .MaskedError = NoMasking,
        .NonBenignError = FullPropagation - NoMasking
    };
}

void AddToChain(const Instruction* CurrentInstruction, PropagationMetaData MetaData){
    // Continue a chain only when this instruction directly consumes the
    // chain's last instruction. Otherwise, it starts a new chain.
    for (IndividualChains &CurrentChain : AllChains) {
        if (CurrentChain.empty()) continue;

        const Instruction *PreviousInstruction = CurrentChain.back().first;

        bool UsesPrevious = false;
        for (const Use &CurrentInstOperand : CurrentInstruction->operands()) {
            // True indicates current instruction is a consumer of a previous instruction
            // Therefore, still part of same chain. 
            if (CurrentInstOperand.get() == PreviousInstruction) {
                UsesPrevious = true;
                break;
            }
        }

        if (!UsesPrevious) continue;

        // Add current instruction and meta data to current chain. 
        CurrentChain[CurrentInstruction] = MetaData;
        return;
    }

    // No existing chain ends at a value used by Inst, so start one here.
    AllChains.emplace_back(); // Create an empty new chain
    AllChains.back()[CurrentInstruction] = MetaData;
}

void UpdateCummulativePropagation(){
    for (auto& IndividualChain : AllChains){
        
        // Only show chains w/ multiple instructions
        if (IndividualChain.size() <= 1) continue;

        double RunningErrorPropagation{1};
        // double RunningClockCycles{};
        
        for (auto& [Inst, MetaData] : IndividualChain){
            // Keep track of the error propgation
            RunningErrorPropagation *= MetaData.ErrorPropagation;
            
            // Update the error propagation per each instruciton using 
            // the running err. propagation
            MetaData.CummulativeErrorPropagation = RunningErrorPropagation;
        }
    }
}
