# Fast Compiler Level Recovery

This repository contains LLVM DMR and TMR pass plugins and a Basicmath
benchmark. The supported LLFI campaign currently runs on the DMR output.

## Build

Use matching `clang`, `opt`, and LLVM development files. Configure once from the
repository root:

```bash
export PATH="$HOME/llvm-project/build/bin:$PATH"
cmake -S . -B build -DLLVM_DIR="$(llvm-config --cmakedir)"
```

## DMR and LLFI

Build the DMR IR and run 50 LLFI trials:

```bash
python3 run_command.py --dmr --inject-flags 50
```

`--inject-flags` accepts an optional run count and defaults to 25. To generate
the DMR files without starting LLFI, omit that option:

```bash
python3 run_command.py --dmr
```

The DMR command writes `build/basicmath_small_before.ll` and
`build/basicmath_small_after.ll` using clang and `opt` from LLVM 3.4. It builds
the shared implementation in `passes/DualModularRedundancy.cpp` with its LLVM
3.4 legacy-pass adapter, so `basicmath_small_after.ll` is the file LLFI injects
into. The same transformation code is also built as an LLVM 22 plugin by
CMake. The Basicmath source is recompiled with clang 3.4 for this output;
LLVM 3.4 cannot parse IR produced by LLVM 22.

DMR duplicates simple loads as well as eligible arithmetic and other
side-effect-free instructions. Volatile or atomic loads remain excluded.
Each run also creates manual comparison executables:

```bash
./execs/exec_basicmath_small_before
./execs/exec_basicmath_small_after
```

Each campaign is saved under `experiments/history/`. Per-trial fault locations
are recorded in the campaign's `llfi/llfi_stat_output/` files and can be mapped
to instructions in `llfi/program-llfi_index.ll` using `fi_index`.

The LLFI runner defaults to `/home/rmengle/opt/llfi-build`,
`/home/rmengle/opt/llvm-3.4-build`, and
`/opt/ohpc/pub/compiler/gcc/9.3.0`. Set `LLFI_BUILD_ROOT`, `LLVM34_ROOT`, or
`GCC_TOOLCHAIN_ROOT` to override those paths.

## TMR

`python3 run_command.py --tmr` is registered as a placeholder. The TMR
transformation and its LLFI-compatible output path are not implemented yet.

