# LLVM pass playground

This repository contains a small C++ input program and an out-of-tree LLVM
pass plugin. The pass visits each defined function and reports its number of
basic blocks, instructions, and calls.

## Build the pass

Use matching versions of `clang++`, `opt`, and `llvm-config`.

```bash
cmake --fresh -S . -B build \
  -DLLVM_DIR="$(llvm-config --cmakedir)" \
  -DCMAKE_CXX_COMPILER=/usr/bin/c++
cmake --build build
```

Here, LLVM itself was built with `/usr/bin/c++` (GCC 8.5). Building the plugin
with the same compiler avoids mixing incompatible `libstdc++` versions. The
`--fresh` option clears any compiler choice cached by an earlier configuration.

This creates `build/HelloPass.so` (or the platform's equivalent shared-library
extension).

## Compile and inspect the practice program

Compile `src/main.cpp` to readable LLVM IR:

```bash
clang++ -O0 -Xclang -disable-O0-optnone -fno-discard-value-names \
  -S -emit-llvm src/main.cpp -o build/main.ll
```

Run the pass and print its messages without producing an output file:

```bash
opt -load-pass-plugin=build/HelloPass.so \
  -passes=hello-pass -disable-output build/main.ll
```

To see the IR emitted after the pass, replace `-disable-output` with:

```bash
-S -o build/main.after.ll
```

Now change `src/main.cpp`, regenerate `build/main.ll`, and rerun `opt`. You only
need to rebuild with `cmake --build build` after changing
`passes/HelloPass.cpp`.

## Good first pass exercises

1. Print the name of every instruction opcode with `I.getOpcodeName()`.
2. Count conditional branches using `isa<BranchInst>(I)`.
3. Inspect calls with `dyn_cast<CallBase>(&I)` and print their callees.
4. Insert a call or modify an instruction, then return
   `PreservedAnalyses::none()`.
