# Fast Compiler Level Recovery

This project builds LLVM passes for compiler-level redundancy and applies them
to Basicmath, Stringsearch, Qsort, LULESH, and heFFTe. The DMR (dual modular redundancy) and TMR (triple
modular redundancy) passes transform LLVM IR. Their output can optionally be
run through [LLTFI](https://github.com/DependableSystemsLab/LLTFI) to inject
faults and retain experiment results.

## Repository layout

- `passes/` — DMR and TMR LLVM pass implementations
- `Benchmarks/basicmath/` — Basicmath benchmark sources
- `Benchmarks/stringsearch/` and `Benchmarks/qsort-large/` — benchmark sources and Qsort input
- `Benchmarks/lulesh/` and `Benchmarks/heffte/` — C++ benchmark sources
- `run_command.py` — builds and applies redundancy passes, and optionally runs LLTFI
- `experiments/history/` — saved LLTFI campaign inputs and outputs
- `build/` — generated build files and LLVM IR

## Dependencies

- 64-bit Linux
- Python 3
- Git, CMake, a C++ compiler, and GNU `objdump` (binutils)
- LLVM 20 or newer, with `llvm-config`, `clang`, and `opt` from the same install
- For LULESH and heFFTe, `clang++` and `llvm-link` from that LLVM installation
- For heFFTe, Open MPI with `mpicxx` on `PATH` (or set `MPICXX`)
- PyYAML (needed by LLTFI)

Set `LLVM_CONFIG` so the runner can locate the LLVM tools and CMake files.
For fault injection, also set `LLTFI_BUILD_ROOT` to a complete LLTFI build
that uses the same LLVM installation.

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

From the repository root, build either redundancy variant of Basicmath:

```bash
python3 run_command.py --dmr --basicmath
python3 run_command.py --tmr --basicmath
python3 run_command.py --selective-tmr --basicmath
python3 run_command.py --selective-tmr-workflow --basicmath
```

The selective TMR workflow passes `--opt-level` (default `O0`) to `llc`
before MCA timing and selective TMR. With `--lulesh --opt-level O2`, the
mapping input and assembly are `build/lulesh_mapping_O2_before.ll` and
`build/lulesh_mapping_O2_before.s`. With `--opt-order after`, the suffix
changes to `_after` and IR optimization still happens after mapping.

For each function, the workflow builds `AllChains` from eligible original
instructions before cloning. Edit `SelectInstructions` in
`passes/SelectiveTMRWorkflow.cpp` to choose which instructions to protect.
It selects all eligible instructions by default. Only selected instructions
receive replicas, and votes are inserted where their results feed unselected users.

Each build links the final LLVM IR into a native executable and runs `objdump -S`
on it. The resulting `.s` listing shows instruction addresses, machine-code
bytes, and disassembly interleaved with source lines where available. Both
files use the final IR’s stem under `execs/` (or
`execs/job-<SLURM_JOB_ID>/` in a Slurm job). For the default DMR build, inspect
`execs/basicmath_small_dmr_O0_before.s` or run the executable directly:

```bash
./execs/basicmath_small_dmr_O0_before
```

Add `--inject-faults RUNS` to run that many LLTFI fault-injection trials after
transforming the program. For example:

```bash
python3 run_command.py --dmr --basicmath --inject-faults 10
```

Choose an optimization level and its order relative to the redundancy pass
with `--opt-level {O0,O1,O2,O3}` and `--opt-order {before,after}`. `before` compiles
with that Clang optimization level, then applies DMR or TMR. `after` emits O0
IR with `optnone` disabled, applies DMR or TMR, then runs LLVM's matching
`default<O1>`, `default<O2>`, or `default<O3>` pipeline. O0 adds no optimization pipeline.
For O1/O2/O3 before the redundancy pass, the runner suppresses frontend-generated
LLVM lifetime markers. The runner also removes any remaining lifetime marker
calls from the campaign's `program.ll` because LLTFI can rewrite their operands
into invalid IR. The build's transformed IR retains the optimization output.
Each invocation uses one mode. Repeat the command for each mode, level, and
order you want to compare. For example:

```bash
# Optimize the source first, then add redundancy and run FI.
python3 run_command.py --dmr --basicmath --opt-level O2 --opt-order before --inject-faults 10
python3 run_command.py --tmr --basicmath --opt-level O3 --opt-order before --inject-faults 10
python3 run_command.py --tmr-with-crash --basicmath --opt-level O2 --opt-order before --inject-faults 10

# Add redundancy first, optimize the resulting IR, then run FI.
python3 run_command.py --dmr --basicmath --opt-level O2 --opt-order after --inject-faults 10
python3 run_command.py --tmr --basicmath --opt-level O3 --opt-order after --inject-faults 10
python3 run_command.py --tmr-with-crash --basicmath --opt-level O2 --opt-order after --inject-faults 10
```

Post-pass optimization can simplify or remove redundant instructions and
checks, so compare the transformed IR and FI outcomes for each ordering. The
generated IR filename records the mode, optimization level, and order, for
example `build/basicmath_small_dmr_O2_after.ll`.

Omit the redundancy flag or use `--baseline` to run without a redundancy pass.
Run `./build_all_benchmarks.sh` to build all five benchmarks in all four modes at O0 through O3.
Each executable and its disassembly are saved under `execs/<benchmark>/`.
Run `./baselines.sh` to rebuild just the 20 baseline executables and their
disassemblies in those same directories. These controls match the redundancy
builds: O0 through O3 applies to the IR, and final machine-code generation uses O0.
Baseline `before` uses Clang at the requested level. Baseline `after` starts
with O0 IR and applies the requested LLVM optimization pipeline.

`run_campaign_matrix.sh` submits 120 Slurm jobs on the `contrib` partition,
covering all five benchmarks, baseline, DMR, TMR, and TMR with crash, at O0, O2,
and O3 in both optimization orders. Each job runs 1000 LLTFI trials and can
start as soon as Slurm allocates resources for it. Campaigns go under
`/scratch/rmengle/fast-compiler-level-recovery-experiments` by default. Set
`EXPERIMENTS_DIR` to use another directory. Export the matching LLVM and LLTFI
environment, then run `./run_campaign_matrix.sh` from the repository root.

Select exactly one benchmark. Use `--stringsearch` for the small Stringsearch
workload or `--qsort-large` for Qsort with `input_large.dat`. For example:

```bash
python3 run_command.py --dmr --stringsearch
python3 run_command.py --dmr --qsort-large --inject-faults 10
```

The runner copies Qsort's input into each campaign and passes it to both
profiling and fault injection. Original and transformed IR are named
`stringsearch_small_*.ll` and `qsort_large_*.ll` in `build/`; the suffix
records the selected mode, optimization level, and order.

The runner also builds serial LULESH and the single-rank, stock CPU backend of
heFFTe. Their default workloads use a 5 × 5 × 5 LULESH mesh for five iterations
and an 8 × 8 × 8 double-precision FFT for one run:

```bash
python3 run_command.py --dmr --lulesh
python3 run_command.py --tmr --heffte
python3 run_command.py --dmr --heffte --inject-faults 1
```

The generated modules are named with the benchmark, mode, optimization level,
and order in `build/`. heFFTe requires Open MPI's `mpicxx --showme` options
and an environment in which MPI can initialize local communication. LLTFI
invokes it directly as one MPI rank; distributed injection is not configured.
Campaign runtime arguments are saved in `program-arguments.txt`.
The heFFTe module is substantially larger than the other benchmarks. A
one-trial DMR smoke run did not finish LLTFI instrumentation within four
minutes; full heFFTe fault injection has not yet been verified end to end.

DMR compares floating-point replicas by bit pattern, including NaN values.
It skips PHIs, exception pads and terminators, and skips a comparison if its
values do not dominate the insertion point. Def-use traversal visits each
instruction once per starting definition, so merged paths need not all get
separate comparisons. These restrictions limit coverage.
After building DMR, run `python3 tests/test_dmr_cpp.py` to check C++ exception
handling, matching NaNs, and detection of a deliberately corrupted replica.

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

The separate `TMRForceCrash` plugin traps when its comparisons indicate that
no pair agrees. Run `python3 run_command.py --tmr-with-crash --basicmath` to
build it and transform Basicmath; the output is
`build/basicmath_small_tmr_with_crash_O0_before.ll`. Add `--inject-faults N` to run an
LLTFI campaign with N trials. The runner's `--tmr` still selects the original
TMR plugin. Run `python3 tests/test_tmr_force_crash.py` to check majority voting,
the trap, and a PHI incoming value.

Generated IR is written under `build/`. Slurm jobs use separate
`build/job-<SLURM_JOB_ID>/` directories so campaigns can run concurrently.
LLTFI campaigns are retained under
`experiments/history/` with their input, logs, instrumented IR, and trial
outputs. Fault indices in `llfi/llfi_stat_output/` map to `!llfi_index`
entries in `llfi/program-llfi_index.ll`.

To characterize LLTFI campaigns, run:

```bash
python3 characterize_results.py
python3 characterize_results.py --output /scratch/rmengle/fast-compiler-level-recovery-experiments/results.csv
```

The script writes a CSV with one row per campaign and columns for SDC, crash,
benign, hang, unknown, total FI run counts, and status; it flags campaigns
with unknown outcomes, no trials, or fewer trials than requested. By default it saves
`results.csv` in the searched directory. By default it searches
`/scratch/rmengle/fast-compiler-level-recovery-experiments`. The optional path
can select a campaign or another directory to search. The search skips
directories named `exp-1` or `SOFT TRASH` and their contents. Each
campaign is compared with its own golden standard output. As in the advisor's
script, records containing `hang` or `crash` take precedence; otherwise matching
output is benign and different output is classified as SDC. Missing output or
unrecognized nonempty error records are reported as unknown. The total counts
observed trial IDs, not trials missing both output and error files, so it does
not establish that every requested injection completed. These comparisons
cover standard output only. The analyzer ignores heFFTe's nondeterministic
`Time per run` and derived `Performance` lines when comparing outcomes; raw
stdout remains saved in the LLTFI campaign. LULESH does not print its computed
wall-clock time in its final output.
The command returns a nonzero status if a campaign lacks its golden output,
has no observed trials, or contains unknown outcomes.

Plot the repository's campaign matrix `results.csv` with Matplotlib:

```bash
python3 fault_injection_charts.py
```

The script writes masked-fault and silent-data-corruption charts to `charts/`,
with separate before and after figures. Each benchmark shows O0, O2, and O3
groups with 95% Wilson confidence intervals. Asterisks identify incomplete
campaigns plotted using their observed trial counts. Missing campaigns are
labeled N/A.

To run TMR SDC-site analysis on Slurm and write the table to
`charts/tmr_sdc_sites.png`:

```bash
sbatch check_tmr_sdc_sites.sh
```

The wrapper uses `EXPERIMENTS_DIR` or the default scratch experiment
directory. Pass a directory as the first argument to override it. On compute
nodes where Python lacks Matplotlib, `TMR_SDC_PYTHONPATH` can point to a
shared directory with the Python packages.

The analysis includes regular TMR with optimization before redundancy and TMR
with crash with optimization before or after redundancy. The table shows
injection-site counts for each campaign, labeled by benchmark, method,
optimization level, and order. Progress goes to `%x-%j.out` and errors go to
`%x-%j.err`.
