# LLTFI campaign history

`python3 run_command.py --dmr --inject-flags [RUNS]` creates one timestamped
campaign directory here. Each campaign retains its input, LLTFI logs, baseline,
and trial outputs.

Each runtime injection record is stored at
`llfi/llfi_stat_output/llfi.stat.fi.injectedfaults.0-N.txt`. Its `fi_index`
maps to the matching `!llfi_index` instruction in
`llfi/program-llfi_index.ll`.
