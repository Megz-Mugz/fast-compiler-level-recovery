"""Build a redundancy pass, transform Basicmath, and optionally run LLTFI."""

import argparse
import datetime
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path


def run(command, **kwargs):
    return subprocess.run(command, check=True, **kwargs)


def output(command):
    return run(command, stdout=subprocess.PIPE, universal_newlines=True).stdout.strip()


def check_llvm():
    config = os.environ.get("LLVM_CONFIG")
    if not config:
        raise RuntimeError("LLVM_CONFIG is required; set it to LLVM 20+'s llvm-config")

    config = str(Path(config).expanduser().resolve())
    if not os.path.isfile(config) or not os.access(config, os.X_OK):
        raise RuntimeError("LLVM_CONFIG must point to an executable llvm-config: {}".format(config))
    version = output([config, "--version"])
    try:
        major = int(version.split(".", 1)[0])
    except ValueError as error:
        raise RuntimeError("Could not determine LLVM version: {}".format(version)) from error
    if major < 20:
        raise RuntimeError("LLVM 20 or newer is required; found {}".format(version))

    bindir = Path(output([config, "--bindir"]))
    for tool in ("clang", "opt"):
        if not (bindir / tool).is_file():
            raise RuntimeError("LLVM_CONFIG points to an LLVM install without {}: {}".format(tool, bindir))
    return {
        "bindir": bindir,
        "cmake_dir": output([config, "--cmakedir"]),
        "version": version,
        "clang": str(bindir / "clang"),
        "opt": str(bindir / "opt"),
    }


def build_environment(repo_root, llvm, lltfi=None):
    env = os.environ.copy()
    libraries = []
    if lltfi:
        libraries.append(str(lltfi / "runtime_lib"))
    libraries.append(str(llvm["bindir"].parent / "lib"))

    # The pass plugin may use a newer libstdc++ than the system default. Use
    # the C++ compiler selected by CMake so opt and LLTFI can load it too.
    cache = repo_root / "build/CMakeCache.txt"
    if cache.exists():
        for line in cache.read_text().splitlines():
            if line.startswith("CMAKE_CXX_COMPILER:FILEPATH="):
                compiler = line.split("=", 1)[1]
                if os.path.isfile(compiler):
                    library = output([compiler, "-print-file-name=libstdc++.so"])
                    if os.path.isfile(library):
                        libraries.insert(0, str(Path(library).parent))
                        env["CXX"] = compiler
                break

    if env.get("LD_LIBRARY_PATH"):
        libraries.append(env["LD_LIBRARY_PATH"])
    env["LD_LIBRARY_PATH"] = ":".join(libraries)
    return env


def build_pass(repo_root, llvm, mode):
    build = repo_root / "build"
    cache = build / "CMakeCache.txt"
    cache_text = cache.read_text() if cache.exists() else ""
    configured = (
        "CMAKE_HOME_DIRECTORY:INTERNAL={}\n".format(repo_root) in cache_text
        and any(
            line.startswith("LLVM_DIR:") and line.split("=", 1)[1] == llvm["cmake_dir"]
            for line in cache_text.splitlines()
        )
    )
    if not configured:
        run([
            "cmake", "-S", str(repo_root), "-B", str(build),
            "-DLLVM_DIR={}".format(llvm["cmake_dir"]),
        ])
    target = {
        "dmr": "DualModularRedundancy",
        "tmr": "TripleModularRedundancy",
    }[mode]
    run(["cmake", "--build", str(build), "--target", target])


def transform_basicmath(repo_root, llvm, mode):
    build = repo_root / "build"
    source_dir = repo_root / "Benchmarks/basicmath"
    source = "\n".join(
        '#include "{}"'.format(source_dir / name)
        for name in ("basicmath_small.c", "rad2deg.c", "cubic.c", "isqrt.c")
    ) + "\n"
    original_ir = build / "basicmath_small.ll"
    output_ir = build / "basicmath_small_{}.ll".format(mode)
    env = build_environment(repo_root, llvm)
    plugin_name, pass_name = {
        "dmr": ("DualModularRedundancy", "dual-modular-redundancy"),
        "tmr": ("TripleModularRedundancy", "triple-modular-redundancy"),
    }[mode]

    run([
        llvm["clang"], "-O0", "-Xclang", "-disable-O0-optnone",
        "-fno-discard-value-names", "-Wno-absolute-value", "-S", "-emit-llvm",
        "-I", str(source_dir), "-include", "stdio.h", "-x", "c", "-",
        "-o", str(original_ir),
    ], input=source, universal_newlines=True, env=env)
    run([
        llvm["opt"], "-load-pass-plugin={}".format(build / (plugin_name + ".so")),
        "-passes=function({})".format(pass_name), "-S", str(original_ir),
        "-o", str(output_ir),
    ], env=env)
    return output_ir


def check_lltfi():
    configured_root = os.environ.get("LLTFI_BUILD_ROOT")
    if not configured_root:
        raise RuntimeError("LLTFI_BUILD_ROOT is required; set it to your LLTFI build directory")
    root = Path(configured_root).expanduser().resolve()
    if not root.is_dir():
        raise RuntimeError("LLTFI_BUILD_ROOT is not a directory: {}".format(root))
    required = (
        "bin/instrument", "bin/profile", "bin/injectfault",
        "llvm_passes/llfi-passes.so", "runtime_lib/libllfi-rt.so",
    )
    missing = [path for path in required if not (root / path).is_file()]
    if missing:
        raise RuntimeError(
            "LLTFI is incomplete under {} (missing {}). Set LLTFI_BUILD_ROOT to its build directory."
            .format(root, ", ".join(missing))
        )
    return root


def check_lltfi_llvm(lltfi, llvm):
    config = lltfi / "config/llvm_paths.py"
    if not config.is_file():
        return
    match = re.search(r'^LLVM_DST_ROOT = "(.+)"$', config.read_text(), re.MULTILINE)
    if not match:
        return
    lltfi_config = Path(match.group(1)) / "bin/llvm-config"
    if lltfi_config.is_file() and output([str(lltfi_config), "--version"]) != llvm["version"]:
        raise RuntimeError("LLTFI and this project must use the same LLVM version")


def run_lltfi(repo_root, llvm, lltfi, ir, runs):
    campaign = repo_root / "experiments/history/{}-{}".format(
        ir.stem, datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    )
    campaign.mkdir(parents=True)
    shutil.copyfile(ir, campaign / "program.ll")
    (campaign / "source-path.txt").write_text(str(ir) + "\n")
    (campaign / "input.yaml").write_text(
        """compileOption:
  instSelMethod:
    - insttype:
        include: [all]
        exclude: [ret]
  regSelMethod: regloc
  regloc: dstreg
  tracingPropagation: False
runOption:
  - run:
      numOfRuns: {runs}
      fi_type: bitflip
      fi_random_seed: 3417
""".format(runs=runs)
    )

    env = build_environment(repo_root, llvm, lltfi)
    commands = (
        ("instrument", ["instrument", "--readable", "--dir", "llfi", "-lm", "program.ll"]),
        ("profile", ["profile", "llfi/program-profiling.exe"]),
        ("injection", ["injectfault", "llfi/program-faultinjection.exe"]),
    )
    for name, command in commands:
        with (campaign / (name + ".log")).open("w") as log:
            run([str(lltfi / "bin" / command[0]), *command[1:]], cwd=campaign,
                env=env, stdout=log, stderr=subprocess.STDOUT)
    print("LLTFI campaign saved to {}".format(campaign))


def main():
    parser = argparse.ArgumentParser(
        description="Build DMR or TMR for Basicmath and optionally run LLTFI fault injection."
    )
    mode_group = parser.add_mutually_exclusive_group(required=True)
    mode_group.add_argument("--dmr", dest="mode", action="store_const", const="dmr",
                            help="build and run the DMR workflow")
    mode_group.add_argument("--tmr", dest="mode", action="store_const", const="tmr",
                            help="build and run the TMR workflow")
    parser.add_argument(
        "--inject-flags", type=int, metavar="RUNS",
        help="optionally run this many LLTFI trials after the selected pass",
    )
    args = parser.parse_args()
    if args.inject_flags is not None and args.inject_flags < 1:
        parser.error("RUNS must be at least 1")

    repo_root = Path(__file__).resolve().parent
    llvm = check_llvm()
    build_pass(repo_root, llvm, args.mode)
    ir = transform_basicmath(repo_root, llvm, args.mode)
    if args.inject_flags is not None:
        lltfi = check_lltfi()
        check_lltfi_llvm(lltfi, llvm)
        run_lltfi(repo_root, llvm, lltfi, ir, args.inject_flags)
    else:
        print("{} IR saved to {} (LLTFI skipped)".format(args.mode.upper(), ir))


if __name__ == "__main__":
    try:
        main()
    except (OSError, RuntimeError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))
