#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
llvm34_root="${LLVM34_ROOT:-/home/rmengle/opt/llvm-3.4-build}"
gcc_toolchain_root="${GCC_TOOLCHAIN_ROOT:-/opt/ohpc/pub/compiler/gcc/9.3.0}"
cxx="${CXX:-g++}"
out_dir="$repo_root/build/llfi"
plugin="$out_dir/DualModularRedundancy-llvm34.so"
before="$repo_root/build/basicmath_small_before.ll"
after="$repo_root/build/basicmath_small_after.ll"
llvm_config="$llvm34_root/bin/llvm-config"
clang="$llvm34_root/bin/clang"
opt="$llvm34_root/bin/opt"

for tool in "$llvm_config" "$clang" "$opt"; do
  if [[ ! -x "$tool" ]]; then
    echo "LLVM 3.4 tool not found: $tool (set LLVM34_ROOT)" >&2
    exit 2
  fi
done
if ! command -v "$cxx" >/dev/null 2>&1; then
  echo "C++ compiler not found: $cxx (set CXX)" >&2
  exit 2
fi

mkdir -p "$out_dir"

# Build the shared DMR implementation with its LLVM 3.4 legacy-PM adapter.
# LLVM 3.4's opt provides the LLVM symbols; linking the static LLVM archives
# here would register duplicate command-line options inside opt.
# llvm-config's cxxflags are intentionally word-split into compiler arguments.
# shellcheck disable=SC2046
"$cxx" -DLLFI_LEGACY_LLVM34=1 -shared -fPIC $("$llvm_config" --cxxflags) \
  "$repo_root/passes/DualModularRedundancy.cpp" \
  -o "$plugin"

# LLVM 3.4 predates -fno-discard-value-names and the newer warning controls
# used in the normal workflow, so compile with only flags it understands.
"$clang" -target x86_64-pc-linux-gnu \
  --gcc-toolchain="$gcc_toolchain_root" \
  -O0 -S -emit-llvm -I "$repo_root/Benchmarks/basicmath" \
  -include stdio.h -x c - -o "$before" <<EOF
#include "$repo_root/Benchmarks/basicmath/basicmath_small.c"
#include "$repo_root/Benchmarks/basicmath/rad2deg.c"
#include "$repo_root/Benchmarks/basicmath/cubic.c"
#include "$repo_root/Benchmarks/basicmath/isqrt.c"
EOF

"$opt" -load "$plugin" -dual-modular-redundancy -S "$before" -o "$after"
"$opt" -verify -disable-output "$before"
"$opt" -verify -disable-output "$after"

exec_dir="$repo_root/execs"
mkdir -p "$exec_dir"
for suffix in before after; do
  "$clang" -target x86_64-pc-linux-gnu \
    --gcc-toolchain="$gcc_toolchain_root" \
    "$repo_root/build/basicmath_small_${suffix}.ll" -lm \
    -o "$exec_dir/exec_basicmath_small_${suffix}"
done

printf 'LLFI-compatible IR written to:\n  %s\n  %s\n' "$before" "$after"
printf 'Manual executables written to:\n  %s\n  %s\n' \
  "$exec_dir/exec_basicmath_small_before" \
  "$exec_dir/exec_basicmath_small_after"
