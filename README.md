# Fast Compiler Level Recovery

This project builds LLVM passes for compiler-level redundancy and applies them
to the Basicmath benchmark. The DMR (dual modular redundancy) and TMR (triple
modular redundancy) passes transform LLVM IR. Their output can optionally be
run through [LLTFI](https://github.com/DependableSystemsLab/LLTFI) to inject
faults and retain experiment results.

## Repository layout

- `passes/` — DMR and TMR LLVM pass implementations
- `Benchmarks/basicmath/` — Basicmath benchmark sources
- `run_command.py` — checks dependencies, builds DMR or TMR, and optionally runs LLTFI
- `experiments/history/` — saved LLTFI campaign inputs and outputs
- `build/` — generated build files and LLVM IR

## Dependencies

- 64-bit Linux
- Python 3
- Git, CMake, and a C++ compiler
- LLVM 20 or newer, with `llvm-config`, `clang`, and `opt` from the same install
- PyYAML (needed by LLTFI)

The LLVM installation used to build this project must also be used to build
LLTFI. Set both environment variables to your LLTFI build and its matching LLVM
installation. The runner requires them and uses `LLVM_CONFIG` to find `clang`,
`opt`, and the CMake files:

```bash
export LLTFI_BUILD_ROOT="$HOME/opt/lltfi-build"
export LLVM_CONFIG=/path/to/llvm-install/bin/llvm-config
```

## Installation

Clone and build LLTFI yourself by following the current instructions in the
[LLTFI repository](https://github.com/DependableSystemsLab/LLTFI). Its setup
script takes an LLTFI build directory, the LLVM source directory, and the LLVM
installation/build directory. For example, from your LLTFI checkout:

```bash
./setup -LLFI_BUILD_ROOT /path/to/lltfi-build \
  -LLVM_SRC_ROOT /path/to/llvm-project \
  -LLVM_DST_ROOT /path/to/llvm-install
```

See LLTFI's README and `./setup --help` for its latest dependency and build
requirements. Set `-LLFI_BUILD_ROOT` to `~/opt/lltfi-build` when running
LLTFI's setup script to match the example above. If LLTFI is elsewhere, set
`LLTFI_BUILD_ROOT` to its build directory:

```bash
export LLTFI_BUILD_ROOT=/path/to/lltfi-build
```

The runner does not download or build LLTFI. `LLTFI_BUILD_ROOT` must point to a
complete build containing `bin/instrument`, `bin/profile`, `bin/injectfault`,
the pass plugin, and the runtime library.

## Running

From the repository root, build and run either redundancy workflow without LLTFI:

```bash
python3 run_command.py --dmr
python3 run_command.py --tmr
```

Add `--inject-flags RUNS` to run that many LLTFI fault-injection trials after
transforming the program. For example:

```bash
python3 run_command.py --dmr --inject-flags 10
```

TMR replicates supported scalar computations and ordinary loads, then votes
their values when they reach an unreplicated instruction. It compares floating
point values by their bit patterns. If all three values differ, it continues
with the original value, as there is no majority. PHIs, side effects, volatile
or atomic loads, and unsupported types are not replicated. The pass does not
protect its voter, shared inputs, control flow, or memory itself; a corrupted
address can still cause a fault before voting. This is a research prototype,
not a guarantee of fault recovery.

After building TMR, run `python3 tests/test_tmr.py` to check voting with
deliberately corrupted replicas and the no-majority fallback.

Generated IR is written under `build/`. LLTFI campaigns are retained under
`experiments/history/` with their input, logs, instrumented IR, and trial
outputs. Fault indices in `llfi/llfi_stat_output/` map to `!llfi_index`
entries in `llfi/program-llfi_index.ll`.

## Checking transformations with Alive2

[Alive2](https://github.com/AliveToolkit/alive2) can compare corresponding
functions in the original and transformed IR. Use `verify_ir.py` to choose
two `.ll` files and save a full report. From the repository root:

```bash
python3 run_command.py --dmr
python3 verify_ir.py build/basicmath_small.ll build/basicmath_small_dmr.ll
```

Replace the paths with any original and transformed `.ll` files; put the
original first. The command checks both directions, prints a short result,
and writes Alive2's full output to a timestamped file in
`build/alive2-reports/`. To choose the report path or focus on one function:

```bash
python3 verify_ir.py original.ll transformed.ll --report my-report.txt
python3 verify_ir.py original.ll transformed.ll --func rad2deg
```

The script uses `build/alive2-verifier/alive-tv` by default. If Alive2 is
installed elsewhere, set `ALIVE2_TV=/path/to/alive-tv` in your terminal.
For TMR, generate its IR with `--tmr`, then pass
`build/basicmath_small_tmr.ll` as the second file.

The wrapper checks that the files define the same functions, since Alive2 can
silently skip unmatched functions. It reports `INCORRECT` for a counterexample,
`INCONCLUSIVE` for unsupported IR, a timeout, or a failed proof, and `PROVED`
only when every expected function passes in both directions. Its exit codes
are 1, 2, and 0 respectively. Alive2 itself may return zero even when it
reports an incorrect transformation. Loop checks are bounded, and
interprocedural transformations are not supported. A successful report applies
to Alive2's model and bounds; it does not establish fault detection or recovery
under LLTFI injection.
When the two files are byte-for-byte identical, the wrapper reports
`IDENTICAL FILES` and skips Alive2: no transformation occurred. For different
files, Alive2 accepts unchanged functions by syntax and attempts to prove
changed functions.

For a small reproducible example, the following compares a floating-point
function with a snapshot generated by the current DMR pass:

```bash
python3 verify_ir.py experiments/alive2/dmr-float-original.ll \
  experiments/alive2/dmr-float-transformed.ll
```

The snapshot demonstrates a reported mismatch; it does not automatically
update when the pass changes. Generate fresh IR when checking a new pass.

The local `alive-tv` was built with a separate RTTI-enabled LLVM 22.1, Z3, and
re2c under the ignored `build/` directory. It does not replace `LLVM_CONFIG` or
`LLTFI_BUILD_ROOT`: retain the matching LLVM and LLTFI installations described
above for the runner and fault-injection campaigns. The verifier build is local
and may need rebuilding after `build/` is removed or the repository is moved;
see the Alive2 README for its build prerequisites and instructions.
This build uses Alive2 commit `c6c7a7bb55ae60c895a59fb0984ac0fbab19f97d`,
Z3 4.12.2, and re2c 3.1.
