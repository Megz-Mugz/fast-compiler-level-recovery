// Small legacy-PM DMR pass for the LLVM 3.4 LLFI experiment.
// It duplicates connected chains of pure instructions within each basic block.
#include "llvm/Pass.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/Module.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Transforms/Utils/BasicBlockUtils.h"
#include <map>
#include <set>
#include <vector>

using namespace llvm;

namespace {
class DMR34Pass : public FunctionPass {
public:
  static char ID;
  DMR34Pass() : FunctionPass(ID) {}

  bool runOnFunction(Function &F) override {
    if (F.isDeclaration()) return false;
    bool Changed = false;
    Module *M = F.getParent();
    LLVMContext &C = F.getContext();
    FunctionType *TrapTy = FunctionType::get(Type::getVoidTy(C), false);
    Constant *Trap = M->getOrInsertFunction("llvm.trap", TrapTy);

    for (Function::iterator BI = F.begin(), BE = F.end(); BI != BE; ++BI) {
      BasicBlock &BB = *BI;
      // Build connected components of eligible instructions, linked by SSA use.
      std::vector<Instruction *> Eligible;
      std::set<Instruction *> InSet;
      for (BasicBlock::iterator I = BB.begin(), E = BB.end(); I != E; ++I) {
        if (isEligible(*I)) { Eligible.push_back(&*I); InSet.insert(&*I); }
      }
      std::set<Instruction *> Seen;
      for (unsigned n = 0; n < Eligible.size(); ++n) {
        Instruction *Root = Eligible[n];
        if (Seen.count(Root)) continue;
        std::vector<Instruction *> Chain;
        // Collect all eligible predecessors reachable through operand edges.
        collect(Root, InSet, Seen, Chain);
        if (Chain.empty()) continue;
        // collect() visits operands before their users, so this is clone order.
        std::map<Value *, Value *> Copies;
        Instruction *LastClone = 0;
        for (unsigned k = 0; k < Chain.size(); ++k) {
          Instruction *Orig = Chain[k];
          Instruction *Clone = Orig->clone();
          for (unsigned oi = 0; oi < Clone->getNumOperands(); ++oi) {
            std::map<Value *, Value *>::iterator It = Copies.find(Clone->getOperand(oi));
            if (It != Copies.end()) Clone->setOperand(oi, It->second);
          }
          Clone->insertAfter(LastClone ? LastClone : Chain.back());
          Copies[Orig] = Clone;
          LastClone = Clone;
        }
        // Compare at every chain value that escapes the duplicated subgraph.
        for (unsigned k = 0; k < Chain.size(); ++k) {
          Instruction *Orig = Chain[k];
          bool Escapes = false;
          for (Instruction::use_iterator UI = Orig->use_begin(), UE = Orig->use_end(); UI != UE; ++UI) {
            User *U = *UI;
            Instruction *UseI = dyn_cast<Instruction>(U);
            if (!UseI || !InSet.count(UseI) || !Seen.count(UseI)) { Escapes = true; break; }
          }
          if (!Escapes) continue;
          Instruction *Copy = cast<Instruction>(Copies[Orig]);
          Instruction *Next = Copy->getNextNode();
          if (!Next) continue;
          BasicBlock *Cont = SplitBlock(&BB, Next, this);
          BB.getTerminator()->eraseFromParent();
          BasicBlock *Fail = BasicBlock::Create(C, "dmr.fail", &F, Cont);
          IRBuilder<> B(&BB);
          Value *Equal = equality(B, Orig, Copy);
          B.CreateCondBr(Equal, Cont, Fail);
          IRBuilder<> FB(Fail);
          FB.CreateCall(Trap);
          FB.CreateUnreachable();
          Changed = true;
          // SplitBlock moved the remainder (including other candidate chains)
          // to Cont. Stop here so no cached instruction/block pointers are reused.
          return Changed;
        }
        Changed = true;
      }
    }
    return Changed;
  }

private:
  static bool isEligible(Instruction &I) {
    if (I.isTerminator() || I.getType()->isVoidTy() || isa<PHINode>(I) || isa<StoreInst>(I) || isa<CallInst>(I) || isa<InvokeInst>(I)) return false;
    Type *T = I.getType();
    if (!T->isIntegerTy() && !T->isFloatingPointTy() && !T->isPointerTy()) return false;
    if (LoadInst *L = dyn_cast<LoadInst>(&I)) return L->isSimple();
    return isa<BinaryOperator>(I) || isa<CmpInst>(I) || isa<CastInst>(I) || isa<SelectInst>(I) || isa<GetElementPtrInst>(I);
  }
  static void collect(Instruction *I, const std::set<Instruction *> &Set,
                      std::set<Instruction *> &Seen, std::vector<Instruction *> &Out) {
    if (Seen.count(I)) return;
    Seen.insert(I);
    for (unsigned n = 0; n < I->getNumOperands(); ++n) {
      Instruction *D = dyn_cast<Instruction>(I->getOperand(n));
      if (D && Set.count(D) && D->getParent() == I->getParent()) collect(D, Set, Seen, Out);
    }
    Out.push_back(I);
  }
  static Value *equality(IRBuilder<> &B, Value *A, Value *D) {
    if (A->getType()->isFloatingPointTy()) return B.CreateFCmpUEQ(A, D, "dmr.equal");
    if (A->getType()->isPointerTy() || A->getType()->isIntegerTy()) return B.CreateICmpEQ(A, D, "dmr.equal");
    return ConstantInt::getTrue(A->getContext());
  }
};
char DMR34Pass::ID = 0;
RegisterPass<DMR34Pass> X("dual-modular-redundancy", "Legacy LLVM 3.4 DMR", false, false);
}
