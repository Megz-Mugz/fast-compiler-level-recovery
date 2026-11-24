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
#include "llvm/IR/InstrTypes.h" // Defines CmpInst, ICmpInst, FCmpInst
#include "llvm/Support/FormatVariadic.h" 
#include "llvm/Support/raw_ostream.h"
#include "PropagationMetaData.h"
#include "llvm/ADT/STLExtras.h"


#include <array>  // Fixed-size storage for the two replicas.
#include <string>

// Allows LLVM types such as Function to be written without the llvm:: prefix.
using namespace llvm;

// Keep the implementation private to this source file.
namespace {

// Performs the actual transformation on one function at a time.
class SelectiveTMRTransformation {
public:
  bool run(Function &F) {
    // A declaration has no basic blocks or instructions to transform.
    if (F.isDeclaration())
      return false;

    // Reset per-function state: the same transformation object may be reused.
    Copies.clear();
    Originals.clear();
    // Supply names for originally unnamed instructions in this function.
    unsigned NextCopyID = 0;

    // Collect the original instructions before inserting any replicas or votes.
    for (BasicBlock &BB : F) {
      errs() << "\n\n------ Now processing: " << BB.getName() << " ------\n";
      // Prune chains here,   
      bool SuccessorHasControlFlow = DetermineIfSuccessorBlockHasControlFlow(&BB);

        std::string msg = formatv("Block: {0} {1} candidate for TMR", BB.getName(), (SuccessorHasControlFlow ? "is NOT a VALID" : "IS VALID"));
        errs() << msg << "\n\n";

      for (Instruction &I : BB) {
        if (!SuccessorHasControlFlow)
            // TODO also perform TRIDENT style error prop tuples here
            FillInstructionMetaData(&I);
            Originals.push_back(&I);
      }
    }

    // First create both replicas for each eligible original instruction.
    for (Instruction *Original : Originals) {
      if (!CanReplicate(*Original))
        continue;

      // A name makes the generated IR easier to read; LLVM ensures uniqueness.
      if (!Original->hasName())
        Original->setName("original_" + std::to_string(NextCopyID++));

      // clone() initially copies the original's operands as well as its opcode.
      Instruction *Copy1 = Original->clone();
      Instruction *Copy2 = Original->clone();
      // Label and insert the replicas immediately after the original.
      Copy1->setName(Original->getName() + "_tmr_1");
      Copy2->setName(Original->getName() + "_tmr_2");
      Copy1->insertAfter(Original);
      Copy2->insertAfter(Copy1);
      // Remember which replicas belong to this original for later rewiring.
      Copies[Original] = {Copy1, Copy2};
    }

    // Keep each replica on its own def-use chain wherever possible.
    for (auto &Entry : Copies) {
      // Replica 0 uses replica 0 of its inputs; replica 1 uses replica 1.
      for (unsigned Replica = 0; Replica < 2; ++Replica) {
        Instruction *Copy = Entry.second[Replica];
        for (unsigned Index = 0; Index < Copy->getNumOperands(); ++Index) {

          // dyn_cast returns null for operands that are not instructions.
          auto *Operand = dyn_cast<Instruction>(Copy->getOperand(Index));
          auto Found = Copies.find(Operand);
          // Inputs without replicas, such as constants, remain unchanged.
          if (Found != Copies.end())
            Copy->setOperand(Index, Found->second[Replica]);
        }
      }
    }

    // Vote when a chain reaches an instruction that is not replicated. This
    // covers every operand independently, including addresses, branch
    // conditions, call arguments, return values, and PHI incoming values.
    for (Instruction *User : Originals) {
      // Replicated users already have separate chains; do not vote here.
      if (Copies.count(User))
        continue;

      // Only operands produced by replicated instructions need a vote.
      for (unsigned Index = 0; Index < User->getNumOperands(); ++Index) {
        auto *Original = dyn_cast<Instruction>(User->getOperand(Index));
        auto Found = Copies.find(Original);
        if (Found == Copies.end())
          continue;

        // Normally place the vote immediately before the consuming instruction.
        Instruction *InsertBefore = User;
        // A PHI's incoming value is used on its predecessor edge, so insert
        // the vote before that predecessor's terminator, not before the PHI.
        if (auto *Phi = dyn_cast<PHINode>(User))
          InsertBefore = Phi->getIncomingBlock(Index)->getTerminator();
        IRBuilder<> Builder(InsertBefore);
        // Replace this one operand with the value returned by the voter.
        User->setOperand(Index, Vote(Builder, Original, Found->second));
      }
    }

    // Tell the pass manager whether any instruction was replicated.
    return !Copies.empty();
  }

private:
  
  // Map each original instruction to its first and second replica.
  DenseMap<Instruction *, std::array<Instruction *, 2>> Copies;
  
  // Snapshot of the original instructions, excluding newly generated IR.
  SmallVector<Instruction *, 128> Originals;

  DenseMap<const Instruction *, PropagationMetaData> InstructionMetaData;

  // Decide which instructions this implementation is willing to clone.
  bool CanReplicate(Instruction &I) {
    Type *Ty = I.getType();
    // The voter handles scalar integers, pointers, and floating-point values.
    if (!Ty->isIntOrPtrTy() && !Ty->isFloatingPointTy())
      return false;

    // PHIs must remain together at the start of a block. They also join
    // control-flow paths, so vote their incoming values instead of cloning.
    if (isa<PHINode>(I) || I.isTerminator() || isa<AllocaInst>(I))
      return false;

    // Only non-volatile, non-atomic loads are considered simple.
    if (auto *Load = dyn_cast<LoadInst>(&I))
      return Load->isSimple();

    // Clone only direct calls meeting these memory and execution restrictions.
    if (auto *Call = dyn_cast<CallInst>(&I)) {
      Function *Callee = Call->getCalledFunction();
      // Require a known callee that does not access memory and is speculatable;
      // also reject convergent, musttail, and operand-bundle calls.
      return Callee && Callee->doesNotAccessMemory() &&
             Callee->hasFnAttribute(Attribute::Speculatable) &&
             !Call->isConvergent() && !Call->isMustTailCall() &&
             !Call->hasOperandBundles();
    }

    // Restrict replication to ordinary value operations. In particular,
    // never duplicate memory writes, atomics, exception pads, or terminators.
    return isa<BinaryOperator>(I) || isa<CastInst>(I) ||
           isa<CmpInst>(I) || isa<SelectInst>(I) ||
           isa<GetElementPtrInst>(I) || isa<UnaryOperator>(I);
  }

  // Emit IR that chooses a majority value from the original and two replicas.
  Value *Vote(IRBuilder<> &Builder, Instruction *Original,
              const std::array<Instruction *, 2> &Replicas) {
    // Values are the selectable results; Compared may use alternate bit types.
    Value *Values[] = {Original, Replicas[0], Replicas[1]};
    Value *Compared[] = {Values[0], Values[1], Values[2]};
    Type *Ty = Original->getType();

    // Compare floating-point bit patterns: ordered floating-point equality
    // would treat matching NaNs as different and +0 and -0 as equal.
    if (Ty->isFloatingPointTy()) {
      // Bitcast preserves each bit pattern rather than converting its value.
      Type *Bits = Builder.getIntNTy(Ty->getPrimitiveSizeInBits());
      for (unsigned Index = 0; Index < 3; ++Index)
        Compared[Index] = Builder.CreateBitCast(Values[Index], Bits, "tmr.bits");
    }

    // Compare each pair: original/replica 1, original/replica 2, replicas.
    Value *Equal01 = Builder.CreateICmpEQ(Compared[0], Compared[1], "tmr.eq01");
    Value *Equal02 = Builder.CreateICmpEQ(Compared[0], Compared[2], "tmr.eq02");
    Value *Equal12 = Builder.CreateICmpEQ(Compared[1], Compared[2], "tmr.eq12");
    
    // If the original matches either replica, its value is a majority.
    Value *OriginalHasMajority = Builder.CreateOr(Equal01, Equal02, "tmr.original.majority");
    
    // Otherwise choose replica 1 if the replicas match; if they do not,
    // fall back to the original because there is no identifiable majority.
    // Three defined i1 values cannot all differ, but a faulty comparison or
    // voter can still incorrectly select a path through this logic.
    Value *OtherOrOriginal = Builder.CreateSelect(Equal12, Values[1], Values[0], "tmr.other.or.original");
    // Select the original when it has a majority, or the choice above otherwise.
    return Builder.CreateSelect(OriginalHasMajority, Values[0], OtherOrOriginal, "tmr.voted");
  }

  // Determine if current basic block is eligible for TMR
  bool DetermineIfSuccessorBlockHasControlFlow(BasicBlock* BB){
    for (const BasicBlock *Successor : successors(BB)){
        errs() << Successor->getName() << " is a successor and ";
        for (const Instruction& I : *Successor){
          
            if (isa<CmpInst>(I)){ // accounts for cmp, fcmp, and other types of compare-like insts
                errs() << " DOES contains a cmp instruction" << "\n";
                return true;
            }
        }
    }
    errs() << " DOESN'T contains a cmp instruction" << "\n";
    // Immediate succesor does not contain any cmp instructions
    return false;
  }

  void FillInstructionMetaData(Instruction* CurrentInstruction){
    errs() << "Checking if " << *CurrentInstruction << " uses a prev instruction: " << "\n";
    
    Instruction *PreviousInstruction = CurrentInstruction->getPrevNode();

    if (PreviousInstruction && 
      is_contained(PreviousInstruction->users(), CurrentInstruction)) {
          errs() << PreviousInstruction->getName() << "\n";
    }
  }

};

// Adapter exposing the transformation as an LLVM function pass.
class SelectiveTMRPass
    : public PassInfoMixin<SelectiveTMRPass> {
public:
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &) {
    // A changed function invalidates analyses; an unchanged one preserves them.
    return Transformation.run(F) ? PreservedAnalyses::none()
                                : PreservedAnalyses::all();
  }

private:
  // Holds the transformation and its per-function working state.
  SelectiveTMRTransformation Transformation;
};

} // namespace

// LLVM discovers this exported entry point when loading the plugin.
extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {
      // Identify the plugin and the LLVM version it was built against.
      LLVM_PLUGIN_API_VERSION,
      "SelectiveTMR",
      LLVM_VERSION_STRING,
      // Register a callback that recognizes this pass in a textual pipeline.
      [](PassBuilder &PB) {
        PB.registerPipelineParsingCallback(
            [](StringRef Name, FunctionPassManager &FPM,
               ArrayRef<PassBuilder::PipelineElement>) {
              // Leave other pipeline names for other registered callbacks.
              if (Name != "selective-tmr")
                return false;
              // Add this function pass when its pipeline name is requested.
              FPM.addPass(SelectiveTMRPass());
              return true;
            });
      }};
}
