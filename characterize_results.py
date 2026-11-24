#!/usr/bin/env python3
"""Summarize LLTFI trial outcomes for campaigns under an experiment directory."""

import argparse
import csv
import os
import re
import sys
from pathlib import Path
from typing import Dict, List, Optional, Pattern, Tuple, Union

Trial = Tuple[int, int]
Counts = Tuple[int, int, int, int, int, int]
CsvValue = Union[str, int]

TRIAL: Pattern[str] = re.compile(r"^(?:std_outputfile|errorfile)-run-(\d+)-(\d+)$")
TIMING_LINE: Pattern[bytes] = re.compile(rb"^\s*(Time per run|Performance):")
IGNORED_CAMPAIGN_DIRECTORIES = {"exp-1", "SOFT TRASH"}


def trial_files(directory: str, prefix: str) -> Dict[Trial, str]:
    files: Dict[Trial, str] = {}
    try:
        names = os.listdir(directory)
    except OSError:
        return files

    for name in names:
        match = TRIAL.match(name)
        path = os.path.join(directory, name)
        if match and name.startswith(prefix) and os.path.isfile(path):
            files[(int(match.group(1)), int(match.group(2)))] = path
    return files


def output_without_timing(path: str) -> bytes:
    """Read stdout while excluding heFFTe's nondeterministic timing metrics."""
    with open(path, "rb") as output_file:
        return b"".join(
            line for line in output_file
            if not TIMING_LINE.match(line)
        )


def characterize(llfi: str) -> Counts:
    std_output = os.path.join(llfi, "std_output")
    baseline = os.path.join(llfi, "baseline")
    errdir = os.path.join(llfi, "error_output")
    file_gld_out = os.path.join(baseline, "golden_std_output")

    if not os.path.isfile(file_gld_out):
        raise ValueError("missing golden output: " + file_gld_out)

    output_files = trial_files(std_output, "std_outputfile-")
    error_files = trial_files(errdir, "errorfile-")
    trials: List[Trial] = sorted(set(output_files) | set(error_files))

    sdc_count = 0
    benign_count = 0
    crash_count = 0
    hang_count = 0
    unknown_count = 0

    print("Comparing {} observed trials...".format(len(trials)), flush=True)
    golden_output = output_without_timing(file_gld_out)

    for trial in trials:
        file_out = output_files.get(trial)
        file_err = error_files.get(trial)
        error_msg = ""
        if file_err:
            with open(file_err, errors="replace") as error_file:
                error_msg = error_file.read().lower()

        if "hang" in error_msg:
            hang_count += 1
        elif "crash" in error_msg:
            crash_count += 1
        elif error_msg.strip() or file_out is None:
            unknown_count += 1
        elif output_without_timing(file_out) == golden_output:
            benign_count += 1
        else:
            sdc_count += 1

    return (sdc_count, crash_count, benign_count, hang_count, unknown_count, len(trials))


def requested_run_count(llfi: str) -> Optional[int]:
    input_file = os.path.join(os.path.dirname(llfi), "input.yaml")
    try:
        with open(input_file) as campaign_input:
            for line in campaign_input:
                match = re.match(r"\s*numOfRuns:\s*(\d+)\s*$", line)
                if match:
                    return int(match.group(1))
    except OSError:
        pass
    return None


def format_results(campaign: str, counts: Counts, status: str) -> List[CsvValue]:
    sdc_count, crash_count, benign_count, hang_count, unknown_count, run_count = counts
    return [campaign, sdc_count, crash_count, benign_count, hang_count,
            unknown_count, run_count, status]


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "path", nargs="?",
        default="/scratch/rmengle/fast-compiler-level-recovery-experiments/new-exp",
        help="campaign or directory to search (default: scratch experiment directory)",
    )
    parser.add_argument("--output", help="CSV path (default: results.csv in the searched directory)")
    args = parser.parse_args()

    root = os.path.abspath(args.path)
    if not os.path.isdir(root):
        parser.error("not a directory: " + root)

    campaigns: List[str] = []
    if IGNORED_CAMPAIGN_DIRECTORIES.isdisjoint(Path(root).parts):
        if os.path.basename(root) == "llfi":
            campaigns.append(root)
        for path, dirs, _ in os.walk(root):
            dirs[:] = [name for name in dirs if name not in IGNORED_CAMPAIGN_DIRECTORIES]
            if "llfi" in dirs:
                campaigns.append(os.path.join(path, "llfi"))

    campaigns = sorted(set(campaigns))
    if not campaigns:
        print("No LLTFI campaign directories found under " + root, flush=True)
        return 1

    rows: List[List[CsvValue]] = [[
        "Campaign", "SDC count", "Crash count", "Benign count",
        "Hang count", "Unknown count", "Total FI runs", "Status",
    ]]
    failed = False
    for llfi in campaigns:
        campaign = os.path.dirname(llfi)
        print("Analyzing campaign " + campaign + "...", flush=True)
        try:
            counts = characterize(llfi)
        except (OSError, ValueError) as error:
            rows.append([campaign, "", "", "", "", "", "", str(error)])
            print("Cannot analyze: " + str(error), flush=True)
            failed = True
        else:
            if counts[4]:
                status = "Unknown outcomes"
            elif counts[5] == 0:
                status = "No observed trials"
            else:
                expected = requested_run_count(llfi)
                if expected is not None and counts[5] < expected:
                    status = "Incomplete ({}/{})".format(counts[5], expected)
                else:
                    status = "OK"
            rows.append(format_results(campaign, counts, status))
            if status != "OK":
                failed = True

    output_path = os.path.abspath(args.output or os.path.join(root, "results.csv"))
    try:
        with open(output_path, "w") as result_file:
            csv.writer(result_file).writerows(rows)
    except OSError as error:
        print("Cannot write CSV report: " + str(error), flush=True)
        return 1
    print("CSV results saved to " + output_path, flush=True)

    return int(failed)


if __name__ == "__main__":
    sys.exit(main())
