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

: "${LLVM_CONFIG:?Export LLVM_CONFIG before submitting jobs}"
: "${LLTFI_BUILD_ROOT:?Export LLTFI_BUILD_ROOT before submitting jobs}"

if [[ "${1:-}" == "--run" ]]; then
    mode="${2:?Missing campaign mode}"
    benchmark="${3:?Missing benchmark}"
    opt_level="${4:?Missing optimization level}"
    opt_order="${5:?Missing optimization order}"
    mode_args=()
    case "$mode" in
        baseline) ;;
        dmr|tmr|tmr-with-crash|selective-tmr) mode_args=("--${mode}") ;;
        *) echo "Unknown campaign mode: $mode" >&2; exit 2 ;;
    esac

    export OMP_NUM_THREADS=1
    export OMP_THREAD_LIMIT=1
    export MKL_NUM_THREADS=1
    export OPENBLAS_NUM_THREADS=1
    export EXPERIMENTS_DIR="${EXPERIMENTS_DIR:-/scratch/rmengle/fast-compiler-level-recovery-experiments/new-exp}"
    cd "${SLURM_SUBMIT_DIR:?Submit from the repository root}"
    echo "Starting ${mode} campaign for ${benchmark} at ${opt_level} (${opt_order})"
    python3 run_command.py "${mode_args[@]}" "--${benchmark}" \
        --opt-level "$opt_level" --opt-order "$opt_order" --inject-faults 1000
    echo "Finished ${mode} campaign for ${benchmark} at ${opt_level} (${opt_order})"
    exit 0
fi

script="$(realpath "$0")"
for mode in selective-tmr; do
    for benchmark in basicmath lulesh heffte qsort-large stringsearch; do
        for opt_level in O0 O2 O3; do
            for opt_order in before after; do
                job_name="fi-${mode}-${benchmark}-${opt_level}-${opt_order}"
                job_id=$(sbatch --parsable --export=ALL --job-name="$job_name" \
                    "$script" --run "$mode" "$benchmark" "$opt_level" "$opt_order")
                job_id="${job_id%%;*}"
                echo "Submitted ${job_name} as job ${job_id}"
            done
        done
    done
done
