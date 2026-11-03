#!/usr/bin/env python3
"""Exercise TMR votes after deliberately corrupting replicated IR values."""

import os
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
CONFIG = os.environ["LLVM_CONFIG"]
BINDIR = Path(subprocess.check_output([CONFIG, "--bindir"], universal_newlines=True).strip())
PLUGIN = ROOT / "build/TripleModularRedundancy.so"
sys.path.insert(0, str(ROOT))
from run_command import build_environment, check_llvm

ENV = build_environment(ROOT, check_llvm())
IR = """\
define i32 @main() {
entry:
  %result = add i32 40, 2
  ret i32 %result
}
"""

with tempfile.TemporaryDirectory() as directory:
    directory = Path(directory)
    original = directory / "original.ll"
    transformed = directory / "transformed.ll"
    original.write_text(IR)
    subprocess.run([str(BINDIR / "opt"), f"-load-pass-plugin={PLUGIN}",
                    "-passes=function(triple-modular-redundancy),verify",
                    "-S", str(original), "-o", str(transformed)], check=True, env=ENV)
    base = transformed.read_text()

    # A single wrong original or replica must be outvoted. With three
    # different results, the documented fallback selects the original.
    cases = [({}, 42), ({"result": 3}, 42), ({"result_tmr_1": 3}, 42),
             ({"result_tmr_2": 3}, 42),
             ({"result": 3, "result_tmr_1": 4}, 43)]
    for changes, expected in cases:
        text = base
        for name, constant in changes.items():
            old = f"%{name} = add i32 40, 2"
            assert old in text, old
            text = text.replace(old, f"%{name} = add i32 40, {constant}", 1)
        transformed.write_text(text)
        subprocess.run([str(BINDIR / "opt"), "-passes=verify", "-disable-output",
                        str(transformed)], check=True, env=ENV)
        result = subprocess.run([str(BINDIR / "lli"), str(transformed)], env=ENV)
        assert result.returncode == expected, (changes, result.returncode, expected)

print("TMR majority and no-majority fallback checks passed")
