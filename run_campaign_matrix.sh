#!/bin/bash
#SBATCH --partition=contrib
#SBATCH --time=0-02:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=8GB
#SBATCH --output=fi-%x-%j.out
#SBATCH --error=fi-%x-%j.err

set -euo pipefail

EXPERIMENT_ROOT=/scratch/rmengle/fast-compiler-level-recovery-experiments
SCRIPT="$(realpath "$0")"

# Submitted jobs call this script again with --run and their mode/benchmark.
if [[ "${1:-}" == "--run" ]]; then
    : "${MODE:?Missing campaign mode}"
    : "${BENCHMARK:?Missing benchmark}"
    : "${LLVM_CONFIG:?Export LLVM_CONFIG before submitting jobs}"
    : "${LLTFI_BUILD_ROOT:?Export LLTFI_BUILD_ROOT before submitting jobs}"

    export OMP_NUM_THREADS=1
    export OMP_THREAD_LIMIT=1
    export MKL_NUM_THREADS=1
    export OPENBLAS_NUM_THREADS=1
    export EXPERIMENTS_DIR="$EXPERIMENT_ROOT"
    cd "${SLURM_SUBMIT_DIR:?Submit from the repository root}"
    echo "Starting ${MODE} campaign for ${BENCHMARK}"
    python3 run_command.py "--${MODE}" "--${BENCHMARK}" --inject-flags 1000
    echo "Finished ${MODE} campaign for ${BENCHMARK}"
    exit 0
fi

PREVIOUS_JOB=""
for MODE in baseline dmr tmr; do
    for BENCHMARK in basicmath lulesh heffte qsort-large stringsearch; do
        JOB_NAME="fi-${MODE}-${BENCHMARK}"
        if [[ -n "$PREVIOUS_JOB" ]]; then
            JOB_ID=$(sbatch --parsable \
                --dependency="afterany:${PREVIOUS_JOB}" \
                --job-name="$JOB_NAME" \
                --export="ALL,MODE=${MODE},BENCHMARK=${BENCHMARK}" \
                "$SCRIPT" --run)
        else
            JOB_ID=$(sbatch --parsable \
                --job-name="$JOB_NAME" \
                --export="ALL,MODE=${MODE},BENCHMARK=${BENCHMARK}" \
                "$SCRIPT" --run)
        fi
        JOB_ID="${JOB_ID%%;*}"
        echo "Submitted ${JOB_NAME} as job ${JOB_ID}"
        PREVIOUS_JOB="$JOB_ID"
    done
done
