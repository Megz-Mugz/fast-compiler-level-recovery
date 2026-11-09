# LLTFI campaign history

`python3 run_command.py --dmr --basicmath --inject-flags RUNS` creates one timestamped
campaign directory here. Each campaign retains its input, LLTFI logs, and trial
outputs.

## Map a fault record to its LLVM instruction

Run the lookup from the campaign directory. A record's `fi_index` is the
static instruction ID assigned by LLTFI. It is not the trial number or a source
line number. The `RUNS` argument controls how many injection trials run; the
`fi_index` identifies the instruction targeted in a particular record.

1. Find the injection record under
   `llfi/llfi_stat_output/llfi.stat.fi.injectedfaults.*.txt` and note its
   `fi_index`. For example, suppose the value is `123`.
2. Find the LLVM metadata definition containing that ID:

   ```bash
   grep -n 'i64 123' llfi/program-llfi_index.ll
   ```

   Suppose this prints `!67 = !{i64 123}`. The metadata node's name is `67`.
3. Find the instruction carrying that metadata node:

   ```bash
   grep -n '!llfi_index !67' llfi/program-llfi_index.ll
   ```

   The matching line is the LLVM IR instruction associated with `fi_index`
   `123`. Replace `123` and `67` with the values from your file. The grep line
   number is a line in the IR file, not a line in the original C source.
