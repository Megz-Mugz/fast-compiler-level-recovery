# Fast Compiler Level Recovery

This project builds LLVM passes for compiler-level redundancy and applies them
to the Basicmath benchmark. The DMR (dual modular redundancy) and TMR (triple
modular redundancy) passes transform LLVM IR. DMR output can optionally be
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
export LLVM_CONFIG=/home/rmengle/llvm-project/build/bin/llvm-config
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

The TMR pass is currently a placeholder, so `--tmr` builds and runs its plugin
pipeline but does not yet change the input IR.

Generated IR is written under `build/`. LLTFI campaigns are retained under
`experiments/history/` with their input, logs, instrumented IR, and trial
outputs. Fault indices in `llfi/llfi_stat_output/` map to `!llfi_index`
entries in `llfi/program-llfi_index.ll`.
