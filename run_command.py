import subprocess
import re

def manipulate_pass_name(pass_name: str) -> str:

    res = re.findall(r"[A-Z][^A-Z]*", string=pass_name)
            
    final_pass_name = ""
    for word in res:
        final_pass_name += word.lower() + "-"
    
    return final_pass_name[:len(final_pass_name)-1]


def transform_program(executable: str = "main", pass_name: str = "HelloPass") -> None:
    
    formal_pass_name = manipulate_pass_name(pass_name = pass_name)
    
    # generate .ll file
    subprocess.run(
        [
            "clang++",
            "-O0",
            "-Xclang",
            "-disable-O0-optnone",
            "-fno-discard-value-names",
            "-S",
            "-emit-llvm",
            f"src/{executable}.cpp",
            "-o",
            f"build/{executable}.ll",
        ],
        check=True,
    )

    # perform transformation
    subprocess.run(
        [
            "opt",
            "-load-pass-plugin=build/DualModularRedundancy.so",
            f"-passes={formal_pass_name}",
            "-disable-output",
            f"build/{executable}.ll",
        ],
        check=True,
    )


def transform_basicmath_small(pass_name: str = "DualModularRedundancy") -> None:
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
            "build/basicmath_small.ll",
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
    subprocess.run(
        [
            "opt",
            "-load-pass-plugin=build/DualModularRedundancy.so",
            f"-passes={formal_pass_name}",
            "-disable-output",
            "build/basicmath_small.ll",
        ],
        check=True,
    )

def rebuild_passes() -> None:
    subprocess.run(["cmake", "--build", "build"], check=True)

def main():
    rebuild_passes()
    transform_basicmath_small()


if __name__ == "__main__":
    main()
