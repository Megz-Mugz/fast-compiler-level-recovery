# Fast Compiler Level Recovery

This project builds LLVM passes for compiler-level redundancy and applies them
to the Basicmath benchmark. The DMR (dual modular redundancy) and TMR (triple
modular redundancy) passes transform LLVM IR. DMR output can optionally be
run through [LLTFI](https://github.com/DependableSystemsLab/LLTFI) to inject
faults and retain experiment results.

## Repository layout

- `passes/` — DMR and TMR LLVM pass implementations
- `Benchmarks/basicmath/` — Basicmath benchmark sources
- `run_command.py` — builds the pass plugin, generates transformed IR, and
  optionally runs an LLTFI campaign
- `experiments/history/` — saved LLTFI campaign inputs and outputs
- `build/` — generated build files and LLVM IR
- `execs/` — generated before/after executables for Basicmath

## Dependencies

- 64-bit Linux
- Python 3
- Git, CMake, and a C++ compiler
- LLVM 20 or newer, with `llvm-config`, `clang`, and `opt` available
- PyYAML (needed by LLTFI)

The LLVM installation used to build this project must also be used to build
LLTFI. `llvm-config`, `clang`, and `opt` should come from that same LLVM
installation. Set `LLVM_CONFIG` if `llvm-config` is not on `PATH`.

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
requirements. For the runner to find LLTFI automatically, set
`-LLFI_BUILD_ROOT` to `~/opt/lltfi-build` when running LLTFI's setup script.
If you install LLTFI elsewhere, set `LLTFI_BUILD_ROOT` to its build directory:

```bash
export LLTFI_BUILD_ROOT=/path/to/lltfi-build
```

The runner does not download or build LLTFI. It looks for a complete LLTFI
build in `~/opt/lltfi-build` by default, or uses `LLTFI_BUILD_ROOT` when set.
The build must contain `bin/instrument`, `bin/profile`, `bin/injectfault`, the
pass plugin, and the runtime library.

## Running

From the repository root, generate DMR IR and run 25 LLTFI fault-injection
trials:

```bash
python3 run_command.py --dmr --inject-flags 25
```

Omit the number to use the default 25 trials. Generate DMR IR without LLTFI:

```bash
python3 run_command.py --dmr
```

Generate TMR IR:

```bash
python3 run_command.py --tmr
```

Fault injection is currently supported with DMR only. Generated IR and
comparison executables are written under `build/` and `execs/`. LLTFI
campaigns are retained under `experiments/history/` with their input, logs,
instrumented IR, and trial outputs. Fault indices in `llfi/llfi_stat_output/`
map to `!llfi_index` entries in `llfi/program-llfi_index.ll`.
