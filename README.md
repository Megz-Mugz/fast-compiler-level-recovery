# Fast Compiler Level Recovery

This project builds LLVM DMR and TMR passes and applies them to the Basicmath
benchmark. DMR output can be run through LLTFI for fault injection.

## Requirements

- Python 3.6 or newer with PyYAML
- Git, CMake, and a C++ compiler
- LLVM 20 or newer, with its `llvm-config`, `clang`, and `opt` on `PATH`

## Run DMR and LLTFI

From the repository root:

```bash
python3 run_command.py --dmr --inject-flags 25
```

Omit `25` to run the default 25 trials, or omit `--inject-flags` to generate
DMR IR without running LLTFI.

On first use, the command builds this project's pass plugin and, if LLTFI is
not already installed, downloads the pinned LLTFI source and builds it under
`build/`. LLVM 22 receives a small compatibility patch during that build. Set
`LLVM_CONFIG` or `LLTFI_BUILD_ROOT` only when you need different installations.

The generated IR and manual comparison executables are written under `build/`
and `execs/`. Each LLTFI campaign is retained under `experiments/history/` with
its input, instrumented IR, logs, baseline, and trial outputs. Fault indices in
`llfi/llfi_stat_output/` map to `!llfi_index` entries in
`llfi/program-llfi_index.ll`.

`python3 run_command.py --tmr` generates the TMR-transformed Basicmath IR.
Fault injection is currently supported with DMR only.
