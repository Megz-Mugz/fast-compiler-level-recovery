# Agent guide: Fast Compiler Level Recovery

## Purpose and current state

This is a research prototype for compiler-level fault tolerance using LLVM IR passes. The immediate work is naive dual modular redundancy (DMR) and triple modular redundancy (TMR) on Basicmath; the longer-term ideas in `TODO.txt` include control-flow-aware TMR, performance and fault-injection evaluation, Alive2 checks, and possibly MLIR. Treat `TODO.txt` as a roadmap, not evidence that a feature works.

DMR currently clones eligible value-producing instructions along def-use chains and inserts comparisons that call `llvm.trap` on a mismatch. Read the implementation before assuming which instructions it handles correctly. TMR is work in progress; do not describe it as implemented or assume `--tmr` builds successfully. `README.md` may lag behind edits in the working tree.

## Map of the repository

- `passes/DualModularRedundancy.cpp` and `passes/TripleModularRedundancy.cpp`: LLVM new-pass-manager function plugins. Their pipeline names are `dual-modular-redundancy` and `triple-modular-redundancy`.
- `CMakeLists.txt`: builds the two pass plugins with LLVM 20+ and C++17.
- `run_command.py`: checks the LLVM/LLTFI environment, builds one plugin, compiles Basicmath to IR, applies the pass, and optionally runs an LLTFI campaign.
- `verify_ir.py`: compares chosen original and transformed `.ll` files with Alive2 in both directions and saves a report under `build/alive2-reports/` by default.
- `Benchmarks/basicmath/`: benchmark C sources. The runner compiles the small workload by including `basicmath_small.c`, `rad2deg.c`, `cubic.c`, and `isqrt.c` into one translation unit.
- `build/`: generated plugins and IR; `execs/`: local generated executables/output. Both are ignored by Git.
- `experiments/history/`: timestamped LLTFI campaigns, ignored by Git except its README. Preserve existing campaigns as research evidence. Read `experiments/history/README.md` for mapping an LLTFI `fi_index` to IR.

## Environment and useful commands

Use one LLVM installation for CMake, `clang`, `opt`, and LLTFI. The runner requires `LLVM_CONFIG` pointing to executable `llvm-config` from LLVM 20+; fault injection also requires `LLTFI_BUILD_ROOT` pointing to a complete matching LLTFI build. Consult `README.md` for setup details. Do not hard-code a user's local installation path into scripts or documentation.

LLTFI fault injection is central to evaluating this research. Preserve the existing LLVM/LLTFI workflow when adding verification tools; keep any separate verifier toolchain isolated, and check the affected LLTFI workflow when changes could affect it.

From the repository root:

```bash
python3 run_command.py --dmr
python3 run_command.py --tmr
python3 run_command.py --dmr --inject-flags 10
```

The first two commands build a plugin and write transformed IR under `build/`; they do not run the transformed program or prove semantic correctness. `--inject-flags N` adds an LLTFI campaign with N trials and can take substantially longer. For a focused build, use `cmake --build build --target DualModularRedundancy` or `TripleModularRedundancy` after configuring CMake with the matching LLVM CMake directory.

## How to work here

1. Start with `git status --short`, then read the relevant pass, runner, and recent experiment notes. Preserve unrelated or unfinished user edits; never reset them to make a task easier.
2. State the intended behavioral change and its correctness assumptions before making a nontrivial pass change. In LLVM IR, check side effects, memory ordering, dominance, PHI nodes, terminators, types, and control flow before cloning, moving, or comparing instructions.
3. Make a focused change. Keep pass names and runner mappings in sync when changing interfaces. Do not silently broaden the set of instructions eligible for duplication.
4. Verify in layers appropriate to the change: build the affected plugin; run `opt` or the runner on a small input; use `opt -verify` on transformed IR; execute original and transformed programs with the same input when behavior matters. A successful build or valid IR alone does not establish fault tolerance.
5. For fault-injection or performance claims, record the exact LLVM/LLTFI versions, command, input, trial count, baseline, and observed result. Distinguish measured findings from hypotheses. Compare outcomes against the golden output and report crashes, timeouts, silent data corruption, and correct results separately when the data allows.
6. Report what changed, the checks actually run, their results, and any remaining limitations. If a prerequisite is missing or existing WIP prevents a check, say so explicitly.

Prefer small deterministic IR examples for pass edge cases and meaningful regression checks for any bug fixed. Avoid editing generated files in `build/`, `execs/`, or saved experiment campaigns by hand. Update `README.md` when user-facing commands or the documented project state changes.

When a research direction is ambiguous, propose the smallest experiment that could distinguish the competing explanations, then carry it out when feasible. Surface correctness or measurement flaws directly, even if a result initially looks promising. Keep the user's research objective in view while making routine implementation decisions autonomously.
