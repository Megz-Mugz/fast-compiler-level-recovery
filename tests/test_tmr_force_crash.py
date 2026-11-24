#!/usr/bin/env python3
"""Check force-crash voting with deliberately changed replica values."""

from pathlib import Path
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from run_command import build_environment, llvm_directory

bindir = llvm_directory("--bindir")
env = build_environment(ROOT, bindir)
plugin = ROOT / "build/TMRForceCrash.so"
ir = """\
define i32 @main() {
entry:
  %result = add i32 40, 2
  br label %join
join:
  %chosen = phi i32 [ %result, %entry ]
  ret i32 %chosen
}
"""

with tempfile.TemporaryDirectory() as temp:
    source = Path(temp) / "input.ll"
    output = Path(temp) / "output.ll"
    source.write_text(ir)
    subprocess.run([str(bindir / "opt"), f"-load-pass-plugin={plugin}",
                    "-passes=function(tmr-force-crash),verify", "-S",
                    str(source), "-o", str(output)], check=True, env=env)
    base = output.read_text()
    assert "call void @llvm.trap()" in base
    # The majority condition must branch to the trap on false, without the
    # old inverted comparisons and AND sequence.
    copies_equal = re.search(r"(%[\w.]+) = icmp eq i32 %result_tmr_1, %result_tmr_2\b", base)
    assert copies_equal, base
    assert re.search(r"%tmr\.any\.majority\w* = or i1 %tmr\.original\.majority\w*, "
                     + re.escape(copies_equal.group(1)) + r"\b", base)
    branch = re.search(r"br i1 %tmr\.any\.majority\w*, label %([\w.]+), label %([\w.]+)", base)
    assert branch, base
    trap_block = re.search(r"^" + re.escape(branch.group(2)) + r":.*?(?=^\w[\w.]*:|\Z)",
                           base, re.MULTILINE | re.DOTALL)
    assert trap_block and "call void @llvm.trap()" in trap_block.group()
    assert "tmr.no.majority" not in base
    cases = [({}, 42), ({"result": 3}, 42),
             ({"result_tmr_1": 3}, 42), ({"result_tmr_2": 3}, 42),
             ({"result": 3, "result_tmr_1": 4}, None)]
    for changes, expected in cases:
        text = base
        for name, constant in changes.items():
            old = f"%{name} = add i32 40, 2"
            assert old in text, old
            text = text.replace(old, f"%{name} = add i32 40, {constant}", 1)
        output.write_text(text)
        subprocess.run([str(bindir / "opt"), "-passes=verify", "-disable-output",
                        str(output)], check=True, env=env)
        result = subprocess.run([str(bindir / "lli"), str(output)], env=env,
                                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        if expected is None:
            assert result.returncode < 0, (changes, result.returncode)
        else:
            assert result.returncode == expected, (changes, result.returncode)

print("TMR force-crash majority, no-majority, and PHI checks passed")
