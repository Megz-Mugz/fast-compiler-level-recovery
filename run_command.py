"""Build a redundancy pass, transform a benchmark, and optionally run LLTFI."""

import argparse
import datetime
import os
import re
import shlex
import shutil
import subprocess
import sys
from pathlib import Path


def run(command, **kwargs):
    return subprocess.run(command, check=True, **kwargs)


def output(command):
    return run(command, stdout=subprocess.PIPE, universal_newlines=True).stdout.strip()


def build_directory(repo_root):
    """Keep concurrently scheduled Slurm jobs from overwriting shared IR."""
    job_id = os.environ.get("SLURM_JOB_ID")
    return repo_root / "build" / ("job-" + job_id) if job_id else repo_root / "build"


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
    cache = build_directory(repo_root) / "CMakeCache.txt"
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
    build = build_directory(repo_root)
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
        "tmr_with_crash": "TMRForceCrash",
    }[mode]
    run(["cmake", "--build", str(build), "--target", target])


def transform_benchmark(repo_root, llvm, mode, benchmark, opt_level, opt_order):
    build = build_directory(repo_root)
    build.mkdir(parents=True, exist_ok=True)
    source_dir = repo_root / "Benchmarks" / benchmark
    compile_level = opt_level if opt_order == "before" else "O0"
    compile_flags = ["-" + compile_level]
    if compile_level == "O0":
        compile_flags += ["-Xclang", "-disable-O0-optnone"]
    elif opt_order == "before":
        # LLTFI's instrumentation pass rewrites pointer operands in lifetime
        # intrinsics and then fails LLVM verification. These markers do not
        # affect program behavior, so omit them from optimized pre-pass IR.
        compile_flags += ["-Xclang", "-disable-lifetime-markers"]

    if benchmark in ("lulesh", "heffte"):
        original_ir = build / (benchmark + ".ll")
        cxx = llvm["bindir"] / "clang++"
        linker = llvm["bindir"] / "llvm-link"
        if not cxx.is_file() or not linker.is_file():
            raise RuntimeError("LLVM installation needs clang++ and llvm-link")
        flags = ["-std=c++11", "-fno-discard-value-names", "-I", str(source_dir)]
        if benchmark == "lulesh":
            flags += ["-DUSE_MPI=0"]
            files = [source_dir / (name + ".cc") for name in
                     ("lulesh-comm", "lulesh-init", "lulesh-util", "lulesh-viz", "lulesh")]
        else:
            flags += mpi_options("compile")
            for directory in ("include", "stock-config", "test"):
                flags += ["-I", str(source_dir / directory)]
            files = [source_dir / "src" / (name + ".cpp") for name in
                     ("heffte_c", "heffte_compute_transform", "heffte_magma_helpers",
                      "heffte_plan_logic", "heffte_reshape3d")]
            files.append(source_dir / "benchmarks/speed3d_c2c.cpp")
        # Put the requested level after wrapper flags so it takes precedence.
        flags += compile_flags
        objects_dir = build / (benchmark + "-bitcode")
        objects_dir.mkdir(parents=True, exist_ok=True)
        objects = []
        for file in files:
            obj = objects_dir / (file.stem + ".bc")
            run([str(cxx), *flags, "-emit-llvm", "-c", str(file), "-o", str(obj)])
            objects.append(str(obj))
        run([str(linker), "-S", *objects, "-o", str(original_ir)])
        source = None
        source_args = None
    
    elif benchmark == "basicmath":
        source = "\n".join(
            '#include "{}"'.format(source_dir / name)
            for name in ("basicmath_small.c", "rad2deg.c", "cubic.c", "isqrt.c")
        ) + "\n"
        stem = "basicmath_small"
        source_args = ["-include", "stdio.h", "-x", "c", "-"]
    
    else:
        stem, filename = {
            "stringsearch": ("stringsearch_small", "pbmsrch_small.c"),
            "qsort-large": ("qsort_large", "qsort_large.c"),
        }[benchmark]
        source = None
        source_args = ["-std=gnu89", str(source_dir / filename)]
    if source_args is not None:
        original_ir = build / (stem + ".ll")
    output_ir = build / "{}_{}_{}_{}.ll".format(
        stem if source_args is not None else benchmark, mode, opt_level, opt_order
    )
    env = build_environment(repo_root, llvm)

    if source_args is not None:
        run([
            llvm["clang"], *compile_flags,
            "-fno-discard-value-names", "-Wno-absolute-value", "-S", "-emit-llvm",
            "-I", str(source_dir), *source_args,
            "-o", str(original_ir),
        ], input=source, universal_newlines=True, env=env)

    transformed_ir = original_ir
    if mode != "baseline":
        plugin_name, pass_name = {
            "dmr": ("DualModularRedundancy", "dual-modular-redundancy"),
            "tmr": ("TripleModularRedundancy", "triple-modular-redundancy"),
            "tmr_with_crash": ("TMRForceCrash", "tmr-force-crash"),
        }[mode]
        transformed_ir = build / "{}_{}_pass.ll".format(
            stem if source_args is not None else benchmark, mode
        )
        run([
            llvm["opt"], "-load-pass-plugin={}".format(build / (plugin_name + ".so")),
            "-passes=function({})".format(pass_name), "-S", str(original_ir),
            "-o", str(transformed_ir),
        ], env=env)

    if opt_order == "after" and opt_level != "O0":
        run([
            llvm["opt"], "-passes=default<{}>".format(opt_level), "-S",
            str(transformed_ir), "-o", str(output_ir),
        ], env=env)
    else:
        shutil.copyfile(transformed_ir, output_ir)
    return output_ir


def mpi_options(kind):
    wrapper = os.environ.get("MPICXX", "mpicxx")
    try:
        return shlex.split(output([wrapper, "--showme:" + kind]))
    except (OSError, subprocess.CalledProcessError) as error:
        raise RuntimeError("heFFTe requires an Open MPI mpicxx wrapper; set MPICXX") from error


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


def run_lltfi(repo_root, llvm, lltfi, ir, runs, benchmark):
    experiment_root = Path(os.environ.get(
        "EXPERIMENTS_DIR", repo_root / "experiments/history"
    )).expanduser().resolve()
    experiment_root.mkdir(parents=True, exist_ok=True)
    campaign = experiment_root / "{}-{}".format(
        ir.stem, datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    )
    campaign.mkdir(parents=True)
    # Optimization can add lifetime markers even when Clang's frontend omits
    # them. LLTFI may rewrite their alloca operands into invalid values.
    # LLVM prints each of these void intrinsic calls on one line.
    campaign_ir = re.sub(
        r"^[ \t]+(?:(?:musttail|notail|tail) )?call void @llvm\.lifetime\.(?:start|end)\.[^\n]*\n",
        "", ir.read_text(), flags=re.MULTILINE,
    )
    (campaign / "program.ll").write_text(campaign_ir)
    program_args = []
    link_args = ["-lm"]
    
    # for lulesh
    if benchmark == "lulesh":
        program_args = ["-s", "5", "-i", "5"]
        
    # for heffte
    elif benchmark == "heffte":
        program_args = ["stock", "double", "8", "8", "8", "-n1"]
        link_options = mpi_options("link")
        mpi_libs = [option[2:] for option in link_options if option.startswith("-L")]
        for directory in mpi_libs:
            link_args.extend(["-L", directory])
        link_args += [option for option in link_options if option.startswith("-l")]
    
    # for qsort large
    if benchmark == "qsort-large":
        input_file = repo_root / "Benchmarks/qsort-large/input_large.dat"
        campaign_input = campaign / input_file.name
        shutil.copyfile(input_file, campaign_input)
        # LLTFI uses shutil.copy2 to snapshot input arguments. Some shared
        # filesystems reject copying inherited POSIX ACL xattrs via copy2.
        # Keep the file's mode while removing the inherited extended ACL on
        # this newly created campaign copy, not on the benchmark input.
        if "system.posix_acl_access" in os.listxattr(campaign_input):
            os.removexattr(campaign_input, "system.posix_acl_access")
        program_args = [input_file.name]
    (campaign / "source-path.txt").write_text(str(ir) + "\n")
    (campaign / "program-arguments.txt").write_text(
        " ".join(shlex.quote(arg) for arg in program_args) + "\n")
    (campaign / "input.yaml").write_text(
        """compileOption:
  instSelMethod:
    - insttype:
        include: [all]
        exclude: [ret, phi, call]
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
    if benchmark == "heffte":
        env["LD_LIBRARY_PATH"] = ":".join(mpi_libs + [env["LD_LIBRARY_PATH"]])
        # This workload runs as one MPI rank. Avoid UCX, which can fail during
        # MPI_Init on the cluster when LLTFI launches the instrumented process.
        env["OMPI_MCA_pml"] = "ob1"
        env["OMPI_MCA_btl"] = "self,tcp"
    commands = (
        ("instrument", ["instrument", "--readable", "--dir", "llfi", *link_args, "program.ll"]),
        ("profile", ["profile", "llfi/program-profiling.exe", *program_args]),
        ("injection", ["injectfault", "llfi/program-faultinjection.exe", *program_args]),
    )
    for name, command in commands:
        with (campaign / (name + ".log")).open("w") as log:
            run([str(lltfi / "bin" / command[0]), *command[1:]], cwd=campaign,
                env=env, stdout=log, stderr=subprocess.STDOUT)
    print("LLTFI campaign saved to {}".format(campaign))


def main():
    parser = argparse.ArgumentParser(
        description="Build a benchmark with no redundancy, DMR, or TMR and optionally run LLTFI."
    )
    parser.set_defaults(mode="baseline")
    mode_group = parser.add_mutually_exclusive_group()
    mode_group.add_argument("--dmr", dest="mode", action="store_const", const="dmr",
                            help="build and run the DMR workflow")
    mode_group.add_argument("--tmr", dest="mode", action="store_const", const="tmr",
                            help="build and run the TMR workflow")
    mode_group.add_argument("--tmr-with-crash", dest="mode", action="store_const",
                            const="tmr_with_crash",
                            help="build and run TMR with a trap on no majority")
    mode_group.add_argument("--baseline", dest="mode", action="store_const", const="baseline",
                            help="use no redundancy pass (default)")
    benchmark_group = parser.add_mutually_exclusive_group(required=True)
    for benchmark in ("basicmath", "lulesh", "heffte", "qsort-large", "stringsearch"):
        benchmark_group.add_argument(
            "--" + benchmark, dest="benchmark", action="store_const", const=benchmark,
            help="select {}".format(benchmark),
        )
    parser.add_argument(
        "--inject-faults", type=int, metavar="RUNS",
        help="optionally run this many LLTFI trials after the selected transformation pipeline",
    )
    parser.add_argument(
        "--opt-level", choices=("O0", "O2", "O3"), default="O0",
        help="optimization level to apply (default: O0)",
    )
    parser.add_argument(
        "--opt-order", choices=("before", "after"), default="before",
        help="apply the optimization level before or after the redundancy pass (default: before)",
    )
    args = parser.parse_args()
    if args.inject_faults is not None and args.inject_faults < 1:
        parser.error("RUNS must be at least 1")

    repo_root = Path(__file__).resolve().parent
    llvm = check_llvm()
    if args.mode != "baseline":
        build_pass(repo_root, llvm, args.mode)
    ir = transform_benchmark(
        repo_root, llvm, args.mode, args.benchmark, args.opt_level, args.opt_order
    )
    if args.inject_faults is not None:
        lltfi = check_lltfi()
        check_lltfi_llvm(lltfi, llvm)
        run_lltfi(repo_root, llvm, lltfi, ir, args.inject_faults, args.benchmark)
    else:
        label = "untransformed" if args.mode == "baseline" else args.mode.upper()
        print("{} IR saved to {} (LLTFI skipped)".format(label, ir))


if __name__ == "__main__":
    try:
        main()
    except (OSError, RuntimeError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))
