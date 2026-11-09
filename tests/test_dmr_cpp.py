#!/usr/bin/env python3
"""Check DMR on matching NaNs and C++ exception-handling IR."""

import os
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from run_command import build_environment, check_llvm

llvm = check_llvm()
env = build_environment(ROOT, llvm)
source = r"""
volatile double zero = 0.0;
__attribute__((noinline)) double calculate() { return zero / zero; }
__attribute__((noinline)) int may_throw(bool b) { if (b) throw 42; return 0; }
int main() {
  try { may_throw(false); } catch (int) { return 1; }
  try { may_throw(true); return 3; } catch (int n) { if (n != 42) return 4; }
  volatile double result = calculate();
  return result == result ? 2 : 0;
}
"""

with tempfile.TemporaryDirectory() as tmp:
    tmp = Path(tmp)
    cpp, original, transformed, executable = [tmp / name for name in
                                                 ("test.cpp", "original.ll", "dmr.ll", "test")]
    cpp.write_text(source)
    subprocess.run([str(llvm["bindir"] / "clang++"), "-O0", "-Xclang",
                    "-disable-O0-optnone", "-S", "-emit-llvm", str(cpp),
                    "-o", str(original)], check=True, env=env)
    subprocess.run([llvm["opt"], "-load-pass-plugin=" + str(ROOT / "build/DualModularRedundancy.so"),
                    "-passes=function(dual-modular-redundancy),verify", "-S",
                    str(original), "-o", str(transformed)], check=True, env=env)
    subprocess.run([str(llvm["bindir"] / "clang++"), str(transformed), "-o", str(executable)],
                   check=True, env=env)
    subprocess.run([str(executable)], check=True, env=env)

    # Corrupt a floating-point replica and make sure the mismatch traps.
    original.write_text("""define i32 @main() {
entry:
  %value = fadd double 1.000000e+00, 2.000000e+00
  %answer = fptosi double %value to i32
  ret i32 %answer
}
""")
    subprocess.run([llvm["opt"], "-load-pass-plugin=" + str(ROOT / "build/DualModularRedundancy.so"),
                    "-passes=function(dual-modular-redundancy),verify", "-S",
                    str(original), "-o", str(transformed)], check=True, env=env)
    text = transformed.read_text()
    assert "%value_dmr = fadd double" in text
    transformed.write_text(text.replace("%value_dmr = fadd double", "%value_dmr = fsub double"))
    subprocess.run([str(llvm["bindir"] / "clang"), str(transformed), "-o", str(executable)],
                   check=True, env=env)
    assert subprocess.run([str(executable)], env=env).returncode < 0

print("DMR C++ exception handling and matching NaNs passed")
