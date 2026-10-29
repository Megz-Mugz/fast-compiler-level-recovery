"""Compare two LLVM IR files with Alive2 and save a readable report."""

import argparse
import datetime
import filecmp
import os
import re
import subprocess
import sys
from pathlib import Path


FUNCTION = re.compile(r'^\s*define\b[^\n]*?@((?:"(?:\\.|[^"])*")|(?:[\w.$-]+))\s*\(', re.M)
SUMMARY = re.compile(
    r"Summary:\s*\n\s*(\d+) correct transformations\s*\n"
    r"\s*(\d+) incorrect transformations\s*\n"
    r"\s*(\d+) failed-to-prove transformations\s*\n"
    r"\s*(\d+) Alive2 errors"
)


def definitions(path):
    return set(FUNCTION.findall(path.read_text()))


def check(alive_tv, source, target, function, timeout, expected):
    command = [str(alive_tv)]
    if function:
        command.append("--func=" + function)
    command.extend([str(source), str(target)])
    try:
        result = subprocess.run(
            command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
            universal_newlines=True, timeout=timeout,
        )
        output = result.stdout
        returncode = result.returncode
        timed_out = False
    except subprocess.TimeoutExpired as error:
        output = error.stdout or b""
        if isinstance(output, bytes):
            output = output.decode("utf-8", errors="replace")
        returncode = None
        timed_out = True

    match = SUMMARY.search(output)
    counts = tuple(int(number) for number in match.groups()) if match else None
    if timed_out:
        status = "INCONCLUSIVE (wall-clock timeout)"
    elif counts and counts[1]:
        status = "INCORRECT (counterexample reported)"
    elif returncode != 0 or not counts or counts[2] or counts[3]:
        status = "INCONCLUSIVE (check did not prove every function)"
    elif counts[0] != expected:
        status = "INCONCLUSIVE (checked {} of {} expected functions)".format(
            counts[0], expected)
    else:
        status = "PROVED within Alive2's model and bounds"
    return command, output, returncode, counts, status


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("original", type=Path, help="original .ll file")
    parser.add_argument("transformed", type=Path, help="transformed .ll file")
    parser.add_argument("--func", help="check only this function name")
    parser.add_argument("--report", type=Path, help="report path (default: build/alive2-reports/)")
    parser.add_argument("--timeout", type=int, default=120,
                        help="wall-clock timeout in seconds per direction (default: 120)")
    args = parser.parse_args()

    if args.timeout < 1:
        parser.error("--timeout must be positive")
    source = args.original.expanduser().resolve()
    target = args.transformed.expanduser().resolve()
    for path in (source, target):
        if not path.is_file():
            parser.error("file does not exist: {}".format(path))
        if path.suffix != ".ll":
            parser.error("expected a .ll file: {}".format(path))

    source_functions = definitions(source)
    target_functions = definitions(target)
    if not source_functions or not target_functions:
        parser.error("could not find function definitions in both files")
    if args.func:
        if args.func not in source_functions or args.func not in target_functions:
            parser.error("function @{} must be defined in both files".format(args.func))
        expected = 1
    else:
        if source_functions != target_functions:
            parser.error("function definitions differ; only in original: {}; only in transformed: {}"
                         .format(sorted(source_functions - target_functions),
                                 sorted(target_functions - source_functions)))
        expected = len(source_functions)

    root = Path(__file__).resolve().parent
    now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%S%fZ")
    label = re.sub(r"[^A-Za-z0-9_.-]", "_", source.stem + "_to_" + target.stem)
    report = args.report or root / "build/alive2-reports/{}_{}.txt".format(label, now)
    report = report.expanduser().resolve()
    report.parent.mkdir(parents=True, exist_ok=True)

    if filecmp.cmp(str(source), str(target), shallow=False):
        content = (
            "LLVM IR comparison\nUTC: {}\nOriginal: {}\nTransformed: {}\n\n"
            "Result: IDENTICAL FILES (byte-for-byte)\n"
            "There is no IR transformation to check. Alive2 was not run.\n"
        ).format(now, source, target)
        report.write_text(content)
        print("Result: IDENTICAL FILES (byte-for-byte); no transformation to check")
        print("Full report: {}".format(report))
        return 0

    alive_tv = Path(os.environ.get("ALIVE2_TV", root / "build/alive2-verifier/alive-tv"))
    if not alive_tv.is_file() or not os.access(str(alive_tv), os.X_OK):
        parser.error("alive-tv not executable: {}; set ALIVE2_TV".format(alive_tv))

    sections = ["Alive2 IR comparison\nUTC: {}\nOriginal: {}\nTransformed: {}\n"
                .format(now, source, target)]
    statuses = []
    for name, first, second in (("Original -> transformed", source, target),
                                ("Transformed -> original", target, source)):
        print("Checking {}...".format(name), flush=True)
        command, output, returncode, counts, status = check(
            alive_tv, first, second, args.func, args.timeout, expected)
        if counts and sum(counts) != expected and status.startswith("INCORRECT"):
            status += "; checked {} of {} expected functions".format(sum(counts), expected)
        statuses.append(status)
        sections.append("\n{}\nCommand: {}\nExit code: {}\nResult: {}\n\n{}"
                        .format(name, " ".join(command), returncode, status, output))
        print("{}: {}".format(name, status))

    report.write_text("\n".join(sections))
    print("Full report: {}".format(report))
    if any(status.startswith("INCORRECT") for status in statuses):
        return 1
    if any(status.startswith("INCONCLUSIVE") for status in statuses):
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
