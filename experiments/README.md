# DMR fault injection

From the repository root, generate the LLVM 3.4-compatible input and run
25 LLFI trials with:

```bash
python3 run_command.py --dmr --inject-flags
```

Choose another number of trials by supplying it after `--inject-flags`, such as
`python3 run_command.py --dmr --inject-flags 50`. Omit `--inject-flags` to
generate the before/after IR without starting a campaign.

The generator recompiles Basicmath with clang 3.4, then applies the shared DMR
implementation from `passes/DualModularRedundancy.cpp` through its legacy-pass
adapter. It writes `build/basicmath_small_before.ll` and
`build/basicmath_small_after.ll`; the latter is passed directly to LLFI.
It also creates `execs/exec_basicmath_small_before` and
`execs/exec_basicmath_small_after` for manual before/after output comparison.
Simple loads are duplicated; volatile and atomic loads are excluded.
Campaign logs, per-trial injected fault records, and output comparisons are
retained under `experiments/history/`. The stand-alone runner can also be
called with any LLVM 3.4-compatible `.ll` file:

```bash
LLFI_RUNS=50 ./experiments/run_fault_injection.sh path/to/program.ll
```

The TMR pass does not yet have a corresponding LLFI-compatible legacy pass.
