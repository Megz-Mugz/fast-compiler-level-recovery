# LLFI Basicmath inputs

Run `python3 run_command.py --dmr` from the repository root to generate the
LLVM 3.4-compatible files `build/llfi/basicmath_before.ll` and
`build/llfi/basicmath_after.ll`. The latter is transformed by the legacy LLVM
3.4 DMR pass in `.support/basicmath/DMR34.cpp`. This separate pass is needed
because LLFI's LLVM 3.4 tools cannot parse IR emitted by the repository's
current LLVM toolchain.

To inject faults into the DMR output as part of the same Python command, run:

```bash
python3 run_command.py --dmr --inject-flags
```

The integrated runner defaults to 25 trials. Set `LLFI_RUNS` to use another
count. To inject faults into the unprotected input or run an independent
campaign, invoke `run_fault_injection.sh` directly with the desired `.ll` file.

Set `LLVM34_ROOT` and `GCC_TOOLCHAIN_ROOT` if the legacy tools are installed in
non-default locations. `LLFI_BUILD_ROOT` selects the LLFI installation. The
runner stores campaign inputs and results under `experiments/history/`.
