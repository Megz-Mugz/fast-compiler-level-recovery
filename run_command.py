import argparse
import os
import re
import subprocess
from pathlib import Path

TMRArgument = "--tmr"
DMRArgument = "--dmr"


def manipulate_pass_name(pass_name: str) -> str:
    
    '''
    take the upper camel case pass name and transforms it 
    to the standard LLVM expects:

    ex. DualModularRedundancy becomes dual-modular-redundancy
    '''

    res = re.findall(r"[A-Z][^A-Z]*", string=pass_name)
            
    final_pass_name = ""
    for word in res:
        final_pass_name += word.lower() + "-"
    
    return final_pass_name[:len(final_pass_name)-1]

def transform_basicmath_small(
    pass_name: str = "TripleModularRedundancy",
) -> None:
    formal_pass_name = manipulate_pass_name(pass_name=pass_name)
    benchmark_dir = "Benchmarks/basicmath"

    # Compile the small benchmark and its supporting C files into LLVM IR.
    subprocess.run(
        [
            "clang",
            "-O0",
            "-Xclang",
            "-disable-O0-optnone",
            "-fno-discard-value-names",
            "-Wno-absolute-value",
            "-S",
            "-emit-llvm",
            "-I",
            benchmark_dir,
            "-include",
            "stdio.h",
            "-x",
            "c",
            "-",
            "-o",
            "build/basicmath_small_before.ll",
        ],
        input=(
            f'#include "{benchmark_dir}/basicmath_small.c"\n'
            f'#include "{benchmark_dir}/rad2deg.c"\n'
            f'#include "{benchmark_dir}/cubic.c"\n'
            f'#include "{benchmark_dir}/isqrt.c"\n'
        ),
        universal_newlines=True,
        check=True,
    )

    # Run the selected LLVM pass on the generated IR.
    opt_command = [
        "opt",
        f"-load-pass-plugin=build/{pass_name}.so",
        "-S",
        f"-passes={formal_pass_name}",
        "build/basicmath_small_before.ll",
        "-o",
        "build/basicmath_small_after.ll",
    ]
    subprocess.run(opt_command, check=True)

def rebuild_passes() -> None:
    subprocess.run(["cmake", "--build", "build"], check=True)

def run_llfi_injection(run_count: int) -> None:
    repo_root = Path(__file__).resolve().parent
    llfi_input = repo_root / "build/basicmath_small_after.ll"
    runner = repo_root / "experiments/run_fault_injection.sh"
    env = os.environ.copy()
    env["LLFI_RUNS"] = str(run_count)
    subprocess.run(
        ["bash", str(runner), str(llfi_input)],
        cwd=repo_root,
        env=env,
        check=True,
    )

def positive_run_count(value: str) -> int:
    try:
        count = int(value)
    except ValueError as error:
        raise argparse.ArgumentTypeError("run count must be an integer") from error
    if count < 1:
        raise argparse.ArgumentTypeError("run count must be at least 1")
    return count


def main():
    parser = argparse.ArgumentParser(
        description="Build Basicmath LLVM IR and optionally inject LLFI faults."
    )
    modes = parser.add_mutually_exclusive_group(required=True)
    modes.add_argument(DMRArgument, action="store_true", help="run the DMR pass")
    modes.add_argument(TMRArgument, action="store_true", help="run the TMR pass")
    parser.add_argument(
        "--inject-flags", nargs="?", const=25, type=positive_run_count,
        metavar="RUNS",
        help="after DMR, inject faults with LLFI (default: 25 runs)",
    )
    args = parser.parse_args()

    if args.inject_flags is not None and not args.dmr:
        parser.error("--inject-flags is currently supported with --dmr only")

    rebuild_passes()

    if args.dmr:
        # The shared DMR source is rebuilt for LLVM 3.4 and writes the
        # canonical, LLFI-compatible build/basicmath_small_after.ll.
        subprocess.run(["bash", "experiments/generate_llfi_ir.sh"], check=True)
        if args.inject_flags is not None:
            run_llfi_injection(args.inject_flags)
    else:
        transform_basicmath_small(pass_name="TripleModularRedundancy")


if __name__ == "__main__":
    main()
