# Fast Compiler Level Recovery

This repository contains LLVM function passes for dual modular redundancy
(DMR) and triple modular redundancy (TMR), a Basicmath example, and a separate
legacy LLFI fault-injection workflow.

## Dependencies

### DMR and TMR

- Python 3
- CMake 3.20 or newer
- A C++17 compiler supported by the selected LLVM build
- LLVM development files and matching `clang`, `opt`, and `llvm-config`
- A C standard library and math library for Basicmath

The project has been used with LLVM 22. Build the plugins against the same
LLVM installation used by `clang` and `opt`:

```bash
clang --version
opt --version
llvm-config --version
cmake --version
export PATH="$HOME/llvm-project/build/bin:$PATH"
cmake -S . -B build -DLLVM_DIR="$(llvm-config --cmakedir)"
```

Build and run a pass from the repository root:

```bash
python3 run_command.py --dmr
python3 run_command.py --tmr
```

The script rebuilds the plugins, compiles the Basicmath sources to LLVM IR,
applies the selected pass, then links before/after executables under
`execs/basicmath/`. The IR files are `build/basicmath_small_before.ll` and
`build/basicmath_small_after.ll`.

### Diagnosing DMR without a debugger

LLDB is not required to inspect the pass’s algorithm. The pass already prints
its def-use chains, duplicate creation, and operand repairs. Run:

```bash
python3 run_command.py --dmr --debug
python3 run_command.py --dmr --debug > build/dmr-debug.log 2>&1
less build/dmr-debug.log
```

This enables LLVM pass-manager tracing and verifies the IR after each pass.
The transformed IR is still written to `build/basicmath_small_after.ll`.
Interactive C++ source stepping is a separate option and requires a working
LLDB or GDB executable on the cluster.

When run with `--dmr`, the script also creates LLVM 3.4-compatible LLFI inputs
at `build/llfi/basicmath_before.ll` and `build/llfi/basicmath_after.ll`. This
uses the separate legacy DMR pass in `experiments/.support/basicmath/DMR34.cpp`;
the current LLVM pass output cannot be read by LLFI's LLVM 3.4 tools. Add
`--inject-flags` to run LLFI on the generated DMR file immediately. This
defaults to 25 trials; a `LLFI_RUNS` environment variable overrides that count:

```bash
python3 run_command.py --dmr --inject-flags
# For example, request 50 trials:
LLFI_RUNS=50 python3 run_command.py --dmr --inject-flags
```

The flag requires `--dmr`. The LLFI runner still keeps each campaign under
`experiments/history/`.

## LLFI fault-injection workflow

LLFI uses a separate legacy toolchain. The runner requires:

- An LLFI build with `bin/instrument`, `bin/profile`, and `bin/injectfault`
- LLVM 3.4-compatible tools used by that LLFI build; the runner verifies that
  the selected IR parses with its `opt`
- Bash, `realpath`, and Python 3
- The GCC runtime/toolchain used for the legacy LLFI binaries (the current
  default is `/opt/ohpc/pub/compiler/gcc/9.3.0`)

Default install paths are `/home/rmengle/opt/llfi-build` and
`/home/rmengle/opt/llvm-3.4-build`. Override them for another machine:

```bash
export LLFI_BUILD_ROOT=/path/to/llfi-build
export LLVM34_ROOT=/path/to/llvm-3.4-build
export GCC_TOOLCHAIN_ROOT=/path/to/gcc-toolchain
```

Run with a known LLVM 3.4-compatible IR file, or omit the path to choose from
the runner’s menu:

```bash
LLFI_RUNS=25 ./experiments/run_fault_injection.sh path/to/program.ll
./experiments/run_fault_injection.sh
```

Each campaign is retained in a timestamped directory under
`experiments/history/`, including inputs, instrumented files, logs, baseline,
trial outputs, and a summary. Optional settings are `LLFI_RUNS` (default
`100`), `LLFI_FAULT_TYPE` (default `bitflip`), and `LLFI_SEED` (default
`3417`). The current configuration injects bit flips into destination
registers.

LLVM 22 DMR/TMR IR cannot be passed directly to LLFI’s LLVM 3.4 tools. The DMR
workflow creates a separate LLVM 3.4-compatible pair as described above. See
[experiments/README.md](experiments/README.md) and
[experiments/history/README.md](experiments/history/README.md) for the retained
legacy Basicmath assets and campaign records.
