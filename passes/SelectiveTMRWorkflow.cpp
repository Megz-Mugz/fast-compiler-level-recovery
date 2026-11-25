#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/IR/CFG.h"
#include "llvm/IR/InstrTypes.h"
#include "llvm/Support/FormatVariadic.h"
#include "llvm/Support/raw_ostream.h"
#include "PropagationMetaData.h"
#include "llvm/ADT/STLExtras.h"

#include <array>
#include <string>

using namespace llvm;

namespace {

class SelectiveTMRWorkflowTransformation {
public:
  // Replicate eligible instructions and vote where their def-use chains end.
  bool run(Function &F) {
    if (F.isDeclaration())
      return false;

    Copies.clear();
    Originals.clear();
    unsigned NextCopyID = 0;

    for (BasicBlock &BB : F) {
      for (Instruction &I : BB) {
        FillInstructionMetaData(&I);
        Originals.push_back(&I);
      }
    }

    for (Instruction *Original : Originals) {
      if (!CanReplicate(*Original))
        continue;

      if (!Original->hasName())
        Original->setName("original_" + std::to_string(NextCopyID++));

      Instruction *Copy1 = Original->clone();
      Instruction *Copy2 = Original->clone();
      Copy1->setName(Original->getName() + "_tmr_1");
      Copy2->setName(Original->getName() + "_tmr_2");
      Copy1->insertAfter(Original);
      Copy2->insertAfter(Copy1);
      Copies[Original] = {Copy1, Copy2};
    }

    for (auto &Entry : Copies) {
      for (unsigned Replica = 0; Replica < 2; ++Replica) {
        Instruction *Copy = Entry.second[Replica];
        for (unsigned Index = 0; Index < Copy->getNumOperands(); ++Index) {

          auto *Operand = dyn_cast<Instruction>(Copy->getOperand(Index));
          auto Found = Copies.find(Operand);
          if (Found != Copies.end())
            Copy->setOperand(Index, Found->second[Replica]);
        }
      }
    }

    for (Instruction *User : Originals) {
      if (Copies.count(User))
        continue;

      for (unsigned Index = 0; Index < User->getNumOperands(); ++Index) {
        auto *Original = dyn_cast<Instruction>(User->getOperand(Index));
        auto Found = Copies.find(Original);
        if (Found == Copies.end())
          continue;

        Instruction *InsertBefore = User;
        if (auto *Phi = dyn_cast<PHINode>(User))
          InsertBefore = Phi->getIncomingBlock(Index)->getTerminator();
        IRBuilder<> Builder(InsertBefore);
        User->setOperand(Index, Vote(Builder, Original, Found->second));
      }
    }

    return !Copies.empty();
  }

private:

  DenseMap<Instruction *, std::array<Instruction *, 2>> Copies;

  SmallVector<Instruction *, 128> Originals;

  // Check whether the pass supports replicating this instruction.
  bool CanReplicate(Instruction &I) {
    Type *Ty = I.getType();
    if (!Ty->isIntOrPtrTy() && !Ty->isFloatingPointTy())
      return false;

    if (isa<PHINode>(I) || I.isTerminator() || isa<AllocaInst>(I))
      return false;

    if (auto *Load = dyn_cast<LoadInst>(&I))
      return Load->isSimple();

    if (auto *Call = dyn_cast<CallInst>(&I)) {
      Function *Callee = Call->getCalledFunction();
      return Callee && Callee->doesNotAccessMemory() &&
             Callee->hasFnAttribute(Attribute::Speculatable) &&
             !Call->isConvergent() && !Call->isMustTailCall() &&
             !Call->hasOperandBundles();
    }

    return isa<BinaryOperator>(I) || isa<CastInst>(I) ||
           isa<CmpInst>(I) || isa<SelectInst>(I) ||
           isa<GetElementPtrInst>(I) || isa<UnaryOperator>(I);
  }

  // Select the bitwise majority, falling back to the original if all three differ.
  Value *Vote(IRBuilder<> &Builder, Instruction *Original,
              const std::array<Instruction *, 2> &Replicas) {
    Value *Values[] = {Original, Replicas[0], Replicas[1]};
    Value *Compared[] = {Values[0], Values[1], Values[2]};
    Type *Ty = Original->getType();

    if (Ty->isFloatingPointTy()) {
      Type *Bits = Builder.getIntNTy(Ty->getPrimitiveSizeInBits());
      for (unsigned Index = 0; Index < 3; ++Index)
        Compared[Index] = Builder.CreateBitCast(Values[Index], Bits, "tmr.bits");
    }

    Value *Equal01 = Builder.CreateICmpEQ(Compared[0], Compared[1], "tmr.eq01");
    Value *Equal02 = Builder.CreateICmpEQ(Compared[0], Compared[2], "tmr.eq02");
    Value *Equal12 = Builder.CreateICmpEQ(Compared[1], Compared[2], "tmr.eq12");

    Value *OriginalHasMajority = Builder.CreateOr(Equal01, Equal02, "tmr.original.majority");

    Value *OtherOrOriginal = Builder.CreateSelect(Equal12, Values[1], Values[0], "tmr.other.or.original");
    return Builder.CreateSelect(OriginalHasMajority, Values[0], OtherOrOriginal, "tmr.voted");
  }
};

class SelectiveTMRWorkflowPass
    : public PassInfoMixin<SelectiveTMRWorkflowPass> {
public:
  // Report which analyses are preserved after transforming the function.
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &) {
    return Transformation.run(F) ? PreservedAnalyses::none()
                                : PreservedAnalyses::all();
  }

private:
  SelectiveTMRWorkflowTransformation Transformation;
};

}

// Register selective-tmr-workflow with the LLVM pipeline parser.
extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {
      LLVM_PLUGIN_API_VERSION,
      "SelectiveTMRWorkflow",
      LLVM_VERSION_STRING,
      [](PassBuilder &PB) {
        PB.registerPipelineParsingCallback(
            [](StringRef Name, FunctionPassManager &FPM,
               ArrayRef<PassBuilder::PipelineElement>) {
              if (Name != "selective-tmr-workflow")
                return false;
              FPM.addPass(SelectiveTMRWorkflowPass());
              return true;
            });
      }};
}
