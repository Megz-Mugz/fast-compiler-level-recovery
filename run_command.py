import subprocess
import re
import sys
import os
from datetime import datetime, date
from pathlib import Path
import shutil

TMRArgument = "--tmr"
DMRArgument = "--dmr"
DebugArgument = "--debug"
InjectFlagsArgument = "--inject-flags"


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
    pass_name: str = "DualModularRedundancy", debug: bool = False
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
    if debug:
        opt_command[1:1] = ["-debug-pass-manager", "-verify-each"]
    subprocess.run(opt_command, check=True)
    timestamp = datetime.now().strftime("%Y%m%d_%H%M")
    
    # TODO clean up later, but for time being clean out everything in execs folder
    folder = Path("execs/basicmath")
    folder.mkdir(parents=True, exist_ok=True)
    
    # Delete everything inside it.
    for item in folder.iterdir():
        if item.is_dir() and not item.is_symlink():
            shutil.rmtree(str(item))
        else:
            item.unlink()
    
    # Link both versions so the documented ./basicmath_small_* commands work.
    for suffix in ("before", "after"):
        subprocess.run(
            [
                "clang",
                f"build/basicmath_small_{suffix}.ll",
                "-lm",
                "-o",
                f"execs/basicmath/basicmath_small_{suffix}_{timestamp}",
            ],
            check=True,
        )

    # LLFI is built against LLVM 3.4, so also emit a separate legacy IR pair.
    # Keep these artifacts distinct from the LLVM version used by this pass.
    if pass_name == "DualModularRedundancy":
        subprocess.run(["bash", "experiments/generate_llfi_ir.sh"], check=True)

def rebuild_passes() -> None:
    subprocess.run(["cmake", "--build", "build"], check=True)

def run_llfi_injection(run_llfi_injection : int = 25) -> None:
    repo_root = Path(__file__).resolve().parent
    llfi_input = repo_root / "build/llfi/basicmath_after.ll"
    runner = repo_root / "experiments/run_fault_injection.sh"
    env = os.environ.copy()
    env.setdefault("LLFI_RUNS", f"{run_llfi_injection}")
    subprocess.run(
        ["bash", str(runner), str(llfi_input)],
        cwd=repo_root,
        env=env,
        check=True,
    )

def main():
    number_of_fi_runs = 25
    
    debug = DebugArgument in sys.argv
    inject_flags = InjectFlagsArgument in sys.argv
    if DMRArgument in sys.argv and TMRArgument in sys.argv:
        raise ValueError("Choose either --dmr or --tmr, not both")
    if debug and DMRArgument not in sys.argv:
        raise ValueError("--debug can only be used with --dmr")
    if inject_flags and (DMRArgument not in sys.argv or TMRArgument in sys.argv):
        raise ValueError("--inject-flags can only be used with --dmr")
    rebuild_passes()
    
    if TMRArgument in sys.argv:
        transform_basicmath_small(pass_name="TripleModularRedundancy")
    elif DMRArgument in sys.argv:
        transform_basicmath_small(pass_name="DualModularRedundancy", debug=debug)
        if inject_flags:
            try:
                number_of_fi_runs = sys.argv[3]
            finally:
                run_llfi_injection(number_of_fi_runs)
    else:
        raise ValueError("Must provide argument flag --dmr or --tmr")


if __name__ == "__main__":
    main()
