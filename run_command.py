import subprocess
import re
import sys
from datetime import datetime, date
from pathlib import Path
import shutil

TMRArgument = "--tmr"
DMRArgument = "--dmr"
DebugArgument = "--debug"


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

def rebuild_passes() -> None:
    subprocess.run(["cmake", "--build", "build"], check=True)

def main():
    debug = DebugArgument in sys.argv
    if debug and DMRArgument not in sys.argv:
        raise ValueError("--debug can only be used with --dmr")
    rebuild_passes()
    
    if TMRArgument in sys.argv:
        transform_basicmath_small(pass_name="TripleModularRedundancy")
    elif DMRArgument in sys.argv:
        transform_basicmath_small(pass_name="DualModularRedundancy", debug=debug)
    else:
        raise ValueError("Must provide argument flag --dmr or --tmr")


if __name__ == "__main__":
    main()
