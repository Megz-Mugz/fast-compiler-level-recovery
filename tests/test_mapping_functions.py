"""Two functions with identical source coordinates must have separate mappings."""

import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from run_command import build_environment, llvm_directory

BINDIR = llvm_directory("--bindir")
ENV = build_environment(ROOT, BINDIR)
SOURCE = """
#line 29 "same.c"
int foo(int x, int y) { return x * y; }
#line 29 "same.c"
int bar(int x, int y) { return x ^ y; }
"""

with tempfile.TemporaryDirectory() as temp:
    ENV["FCLR_MAPPING_BASE"] = str(Path(temp) / "mapping")
    subprocess.run([BINDIR / "clang", "-g", "-O1", "-S", "-emit-llvm",
                    "-x", "c", "-", "-o", "input.ll"], input=SOURCE,
                   universal_newlines=True, cwd=temp, env=ENV, check=True)
    result = subprocess.run([
        BINDIR / "opt",
        "-load-pass-plugin=" + str(ROOT / "build/AssemblyMapping.so"),
        "-load-pass-plugin=" + str(ROOT / "build/SelectiveTMRWorkflow.so"),
        "-passes=assembly-mapping,function(selective-tmr-workflow),verify",
        "-disable-output", "input.ll",
    ], cwd=temp, env=ENV, check=True, stderr=subprocess.PIPE, universal_newlines=True)
    for name, expected, excluded in (("foo", "imull", "xorl"), ("bar", "xorl", "imull")):
        blocks = [block for block in result.stderr.split("Instruction: ")
                  if block.strip().startswith("%" + name + "_")]
        assert len(blocks) == 1, result.stderr
        mnemonics = re.findall(r"Assembly: (\w+)", blocks[0])
        assert expected in mnemonics and excluded not in mnemonics, blocks[0]
