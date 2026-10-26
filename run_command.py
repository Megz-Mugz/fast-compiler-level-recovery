import argparse
import datetime
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path


LLTFI_URL = "https://github.com/DependableSystemsLab/LLTFI.git"
LLTFI_REVISION = "a616d5489050fd9261b686114a48c0061f4c07a5"


def run(command, **kwargs):
    return subprocess.run(command, check=True, **kwargs)


def output(command):
    return run(command, stdout=subprocess.PIPE, universal_newlines=True).stdout.strip()


def llvm_toolchain():
    llvm_config = os.environ.get("LLVM_CONFIG") or shutil.which("llvm-config")
    if not llvm_config:
        raise RuntimeError("LLVM 20 or newer is required; add llvm-config to PATH")
    llvm_config = str(Path(llvm_config).resolve())
    version = output([llvm_config, "--version"])
    try:
        major = int(version.split(".", 1)[0])
    except ValueError:
        raise RuntimeError("Could not determine LLVM version: {}".format(version))
    if major < 20:
        raise RuntimeError("LLVM 20 or newer is required; found {}".format(version))
    return {
        "config": llvm_config,
        "bin": Path(output([llvm_config, "--bindir"])),
        "prefix": Path(output([llvm_config, "--prefix"])),
        "cmake": output([llvm_config, "--cmakedir"]),
        "version": version,
    }


def build_environment(repo_root, llvm_bin, lltfi_root=None):
    env = os.environ.copy()
    libraries = []
    if lltfi_root:
        libraries.append(str(lltfi_root / "runtime_lib"))
    libraries.append(str(llvm_bin.parent / "lib"))

    cache = repo_root / "build/CMakeCache.txt"
    if cache.exists():
        for line in cache.read_text().splitlines():
            if line.startswith("CMAKE_CXX_COMPILER:FILEPATH="):
                compiler = line.split("=", 1)[1]
                if os.path.isfile(compiler):
                    library = output([compiler, "-print-file-name=libstdc++.so"])
                    if os.path.isfile(library):
                        libraries.append(str(Path(library).parent))
                        env["CXX"] = compiler
                break
    if env.get("LD_LIBRARY_PATH"):
        libraries.append(env["LD_LIBRARY_PATH"])
    env["LD_LIBRARY_PATH"] = ":".join(libraries)
    return env


def build_passes(repo_root, llvm):
    build = repo_root / "build"
    cache = build / "CMakeCache.txt"
    cache_text = cache.read_text() if cache.exists() else ""
    configured = (
        "CMAKE_HOME_DIRECTORY:INTERNAL={}\n".format(repo_root) in cache_text
        and any(
            line.startswith("LLVM_DIR:") and line.split("=", 1)[1] == llvm["cmake"]
            for line in cache_text.splitlines()
        )
    )
    if not configured:
        run(["cmake", "-S", str(repo_root), "-B", str(build), "-DLLVM_DIR={}".format(llvm["cmake"])])
    run(["cmake", "--build", str(build)])


def generate_ir(repo_root, llvm, pass_name, pipeline):
    build = repo_root / "build"
    source_dir = repo_root / "Benchmarks/basicmath"
    before = build / "basicmath_small_before.ll"
    after = build / "basicmath_small_after.ll"
    source = "\n".join(
        '#include "{}"'.format(source_dir / name)
        for name in ("basicmath_small.c", "rad2deg.c", "cubic.c", "isqrt.c")
    ) + "\n"
    env = build_environment(repo_root, llvm["bin"])

    run(
        [
            str(llvm["bin"] / "clang"), "-O0", "-Xclang", "-disable-O0-optnone",
            "-fno-discard-value-names", "-Wno-absolute-value", "-S", "-emit-llvm",
            "-I", str(source_dir), "-include", "stdio.h", "-x", "c", "-", "-o", str(before),
        ],
        input=source,
        universal_newlines=True,
        env=env,
    )
    run(
        [
            str(llvm["bin"] / "opt"),
            "-load-pass-plugin={}".format(build / (pass_name + ".so")),
            "-passes=function({})".format(pipeline),
            "-S", str(before), "-o", str(after),
        ],
        env=env,
    )
    for ir in (before, after):
        run([str(llvm["bin"] / "opt"), "-passes=verify", "-disable-output", str(ir)], env=env)

    executables = repo_root / "execs"
    executables.mkdir(exist_ok=True)
    for name, ir in (("before", before), ("after", after)):
        run([str(llvm["bin"] / "clang"), str(ir), "-lm", "-o", str(executables / "exec_basicmath_small_{}".format(name))], env=env)
    return after


def lltfi_root(repo_root):
    configured = os.environ.get("LLTFI_BUILD_ROOT")
    if configured:
        return Path(configured).expanduser().resolve()
    installed = Path.home() / "opt/lltfi-build"
    if (installed / "bin/instrument").is_file():
        return installed
    return repo_root / "build/lltfi"


def has_lltfi(root):
    return all(
        (root / path).is_file()
        for path in (
            "bin/instrument", "bin/profile", "bin/injectfault",
            "llvm_passes/llfi-passes.so", "runtime_lib/libllfi-rt.so",
        )
    )


def install_lltfi(repo_root, llvm, root):
    build = repo_root / "build"
    source = build / "lltfi-source"
    patch = repo_root / "experiments/lltfi-llvm22-compat.patch"
    if not (source / ".git").is_dir():
        if source.exists():
            shutil.rmtree(str(source))
        source.mkdir(parents=True)
        run(["git", "init", str(source)])
        run(["git", "-C", str(source), "remote", "add", "origin", LLTFI_URL])
        run(["git", "-C", str(source), "fetch", "--depth", "1", "origin", LLTFI_REVISION])
        run(["git", "-C", str(source), "checkout", "--detach", "FETCH_HEAD"])

    if int(llvm["version"].split(".", 1)[0]) >= 22:
        applied = subprocess.run(
            ["git", "-C", str(source), "apply", "--reverse", "--check", str(patch)],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
        ).returncode == 0
        if not applied:
            run(["git", "-C", str(source), "apply", str(patch)])

    if root.exists():
        if root == build / "lltfi":
            shutil.rmtree(str(root))
        else:
            raise RuntimeError("LLTFI_BUILD_ROOT exists but is incomplete: {}".format(root))
    llvm_source = llvm["prefix"].parent
    if not (llvm_source / "llvm/include").is_dir():
        llvm_source = llvm["prefix"]

    print("Building LLTFI (first use only)...")
    run(
        [
            sys.executable, str(source / "setup"),
            "-LLFI_BUILD_ROOT", str(root),
            "-LLVM_SRC_ROOT", str(llvm_source),
            "-LLVM_DST_ROOT", str(llvm["prefix"]),
            "-LLVM_GXX_BIN_DIR", str(llvm["bin"]),
        ],
        cwd=str(source),
        env=build_environment(repo_root, llvm["bin"]),
    )
    if not has_lltfi(root):
        raise RuntimeError("LLTFI did not build correctly under {}".format(root))


def run_lltfi(repo_root, llvm, root, ir, runs):
    config = root / "config/llvm_paths.py"
    if config.is_file():
        match = re.search(r'^LLVM_DST_ROOT = "(.+)"$', config.read_text(), re.MULTILINE)
        if match:
            tool = Path(match.group(1)) / "bin/llvm-config"
            if tool.is_file() and output([str(tool), "--version"]) != llvm["version"]:
                raise RuntimeError("LLTFI and this project must use the same LLVM version")

    campaign = repo_root / "experiments/history/{}-{}".format(
        ir.stem, datetime.datetime.utcnow().strftime("%Y%m%dT%H%M%SZ")
    )
    campaign.mkdir(parents=True)
    shutil.copyfile(str(ir), str(campaign / "program.ll"))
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

    env = build_environment(repo_root, llvm["bin"], root)
    commands = (
        ("instrument", ["instrument", "--readable", "--dir", "llfi", "-lm", "program.ll"]),
        ("profile", ["profile", "llfi/program-profiling.exe"]),
        ("injection", ["injectfault", "llfi/program-faultinjection.exe"]),
    )
    for log, command in commands:
        with (campaign / (log + ".log")).open("w") as output_file:
            run([str(root / "bin" / command[0])] + command[1:], cwd=str(campaign),
                env=env, stdout=output_file, stderr=subprocess.STDOUT)
    print("LLTFI campaign saved to {}".format(campaign))


def positive_run_count(value):
    try:
        count = int(value)
    except ValueError:
        raise argparse.ArgumentTypeError("run count must be an integer")
    if count < 1:
        raise argparse.ArgumentTypeError("run count must be at least 1")
    return count


def main():
    parser = argparse.ArgumentParser(description="Build Basicmath with LLVM passes and LLTFI.")
    modes = parser.add_mutually_exclusive_group(required=True)
    modes.add_argument("--dmr", action="store_true")
    modes.add_argument("--tmr", action="store_true")
    parser.add_argument("--inject-flags", nargs="?", const=25, type=positive_run_count,
                        metavar="RUNS", help="run LLTFI after DMR (default: 25 trials)")
    args = parser.parse_args()
    if args.inject_flags is not None and not args.dmr:
        parser.error("--inject-flags is supported with --dmr only")

    root = Path(__file__).resolve().parent
    llvm = llvm_toolchain()
    build_passes(root, llvm)
    pass_name, pipeline = (
        ("DualModularRedundancy", "dual-modular-redundancy")
        if args.dmr else ("TripleModularRedundancy", "triple-modular-redundancy")
    )
    ir = generate_ir(root, llvm, pass_name, pipeline)
    if args.inject_flags is not None:
        lltfi = lltfi_root(root)
        if not has_lltfi(lltfi):
            install_lltfi(root, llvm, lltfi)
        run_lltfi(root, llvm, lltfi, ir, args.inject_flags)


if __name__ == "__main__":
    try:
        main()
    except (OSError, RuntimeError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))
