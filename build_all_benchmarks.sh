#!/usr/bin/env bash
set -eu

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
# modes=(baseline dmr tmr tmr-with-crash selective-tmr)
modes=(selective-tmr)
if (( $# )); then
    if [[ $# != 1 || $1 != --baseline-only ]]; then
        echo "Usage: $0 [--baseline-only]" >&2
        exit 2
    fi
    modes=(baseline)
fi
runner_dir="execs${SLURM_JOB_ID:+/job-${SLURM_JOB_ID}}"
status=0
for benchmark in basicmath lulesh heffte qsort-large stringsearch; do
    destination="execs/$benchmark"
    mkdir -p -- "$destination"
    case "$benchmark" in
        basicmath|stringsearch) stem="${benchmark}_small" ;;
        qsort-large) stem=qsort_large ;;
        *) stem="$benchmark" ;;
    esac
    for mode in "${modes[@]}"; do
        for level in O0 O1 O2 O3; do
            echo "Building $benchmark ($mode, $level)"
            if ! python3 run_command.py "--$mode" "--$benchmark" --opt-level "$level"; then
                echo "Build failed for $benchmark ($mode, $level)" >&2
                status=1
                continue
            fi
            artifact="$runner_dir/${stem}_${mode//-/_}_${level}_before"
            if ! mv -- "$artifact" "$artifact.s" "$destination/"; then
                echo "Could not collect $benchmark ($mode, $level) in $destination" >&2
                status=1
            fi
        done
    done
done
exit "$status"
