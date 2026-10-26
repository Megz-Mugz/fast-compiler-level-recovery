# LLFI campaign history

Each campaign directory keeps the selected input IR, LLFI configuration,
instrumented files and executables, logs, baseline output, and trial outputs.
Completed Basicmath campaigns are in this directory. `incomplete/` contains
failed or interrupted setup attempts retained for reference; it has no complete
100-trial paired results.

The interactive input menu includes the retained `before` and `after` IR files
from completed campaigns. LLFI-generated profiling and fault-injection IR is
left out of that menu.

Start new runs from the repository root with:

```bash
./experiments/run_fault_injection.sh
```
