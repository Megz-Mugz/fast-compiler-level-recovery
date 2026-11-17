#!/bin/bash
#SBATCH --partition=contrib
#SBATCH --time=0-02:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=8GB
#SBATCH --output=%x-%j.out
#SBATCH --error=%x-%j.err

set -euo pipefail

if (( $# == 0 )); then
    set -- "${EXPERIMENTS_DIR:-/scratch/rmengle/fast-compiler-level-recovery-experiments}"
fi

tmr_python_packages="${TMR_SDC_PYTHONPATH:-/scratch/rmengle/tmp/fclr-tmr-python36}"
if [[ -d "$tmr_python_packages" ]]; then
    export PYTHONPATH="$tmr_python_packages${PYTHONPATH:+:$PYTHONPATH}"
fi

exec /usr/bin/python3 -u check_tmr_sdc_sites.py --table charts/tmr_sdc_sites.png "$@"
