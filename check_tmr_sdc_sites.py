#!/usr/bin/env python3
"""Find SDC injection sites in TMR campaigns saved under a directory."""

import argparse
from collections import Counter
from pathlib import Path
import re
import sys

import matplotlib
matplotlib.use("Agg")  # Create the table image without a graphical display.
import matplotlib.pyplot as plt

TIMING = re.compile(rb"^\s*(Time per run|Performance):")
TRIAL = re.compile(r"^(?:std_outputfile|errorfile)-run-(\d+-\d+)$")


def output(path):
    # Match characterize_results.py: timing lines are not correctness output.
    with path.open("rb") as f:
        return b"".join(line for line in f if not TIMING.match(line))


def indexed_instructions(path):
    # LLTFI attaches a metadata node to each instruction and defines its ID
    # separately. Collect both, then map each fi_index to its instruction.
    nodes, instructions = {}, {}
    with path.open(errors="replace") as f:
        for line in f:
            definition = re.match(r"^!(\d+) = !\{i64 (\d+)\}", line)
            if definition:
                nodes[definition.group(1)] = int(definition.group(2))
            attachment = re.search(r"!llfi_index !(\d+)", line)
            if attachment:
                node = attachment.group(1)
                if node in instructions:
                    raise ValueError("Duplicate LLTFI metadata node " + node)
                instructions[node] = line.strip()
    missing = set(instructions) - set(nodes)
    if missing:
        raise ValueError("Missing LLTFI metadata definitions in " + str(path))
    indexed = {}
    for node, instruction in instructions.items():
        index = nodes[node]
        if index in indexed:
            raise ValueError("Duplicate fi_index {} in {}".format(index, path))
        indexed[index] = instruction
    return indexed


def site(instruction):
    # Identify the injected instruction, not the downstream cause of the SDC.
    if re.match(r"%tmr\.voted\d*\s*=\s*select\b", instruction):
        return "Final majority-vote result"
    match = re.search(r"=\s*(?:(?:tail|musttail|notail)\s+)?([a-z][a-z0-9]*)\b", instruction)
    if not match:
        return "Other instruction"
    opcode = match.group(1)
    return {"call": "Call result", "phi": "PHI result",
            "extractvalue": "extractvalue result", "load": "Load result"}.get(
                opcode, opcode + " result")


def trial_files(directory):
    # Some failed trials have an error file but no stdout file.
    if not directory.is_dir():
        raise ValueError("Missing trial directory: " + str(directory))
    return {match.group(1): path for path in directory.iterdir()
            for match in [TRIAL.match(path.name)] if match}


def progress(done, total, message):
    # Progress is based on observed trials, not the number of SDCs found.
    width = 30
    filled = done * width // total
    sys.stderr.write("\r[{}{}] {}/{} ({:3.0f}%) {}".format(
        "#" * filled, "-" * (width - filled), done, total,
        100 * done / total, message).ljust(110))
    sys.stderr.flush()


def save_table(counts, categories, path, unknown):
    # Short names make the table readable; add timestamps if names repeat.
    names = [name.split("_tmr-", 1)[0] for name in counts]
    labels = {"basicmath_small": "Basicmath", "heffte": "HeFFTe",
              "lulesh": "LULESH", "qsort_large": "Quicksort",
              "stringsearch_small": "Stringsearch"}
    headers = [labels.get(name, name.replace("_", " ")) for name in names]
    headers = [label + "\n" + campaign.split("_tmr-", 1)[1]
               if names.count(name) > 1 else label
               for name, label, campaign in zip(names, headers, counts)]

    rows = []
    for category in categories:
        values = [count[category] for count in counts.values()]
        rows.append([category] + values + [sum(values)])
    totals = [sum(count.values()) for count in counts.values()]
    rows.append(["Total"] + totals + [sum(totals)])

    # Use a white background, black borders, and bold headers for a clean image.
    fig, ax = plt.subplots(figsize=(max(10, 4 + len(headers) * 1.4),
                                     max(3, 2.1 + len(rows) * 0.48)))
    ax.axis("off")
    ax.set_title("TMR SDCs by injection site", fontsize=16, fontweight="bold", pad=18)
    table = ax.table(cellText=rows, colLabels=["Injection site"] + headers + ["Total"],
                     colWidths=[0.3] + [0.7 / (len(headers) + 1)] * (len(headers) + 1),
                     cellLoc="center", loc="center")
    table.auto_set_font_size(False)
    table.set_fontsize(10)
    table.scale(1, 2.2)
    for (row, column), cell in table.get_celld().items():
        cell.set_edgecolor("black")
        cell.set_linewidth(0.7)
        if row == 0 or row == len(rows):
            cell.set_facecolor("#eeeeee")
            cell.get_text().set_fontweight("bold")
        if column == 0 and row > 0:
            cell.get_text().set_ha("left")
    if unknown:
        fig.text(0.5, 0.02, "Unknown outcomes excluded: {}".format(sum(unknown.values())),
                 ha="center", fontsize=9)
    fig.tight_layout()
    fig.savefig(str(path), dpi=200, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("campaign_root", type=Path,
                        help="directory containing TMR campaign directories")
    parser.add_argument("--table", type=Path, default=Path("sdc_sites_table.png"),
                        help="output image path (default: sdc_sites_table.png)")
    args = parser.parse_args()

    # Discover campaigns instead of relying on predetermined counts or names.
    campaigns = sorted(p for p in args.campaign_root.iterdir()
                       if p.is_dir() and re.search(r"_tmr-", p.name))
    if not campaigns:
        raise ValueError("No TMR campaigns found in " + str(args.campaign_root))
    data = []
    for campaign in campaigns:
        sys.stderr.write("Scanning campaign: {}\n".format(campaign.name))
        llfi = campaign / "llfi"
        outputs = trial_files(llfi / "std_output")
        errors = trial_files(llfi / "error_output")
        trials = sorted(set(outputs) | set(errors), key=lambda t: tuple(map(int, t.split("-"))))
        if not trials:
            raise ValueError("No observed trials in " + str(campaign))
        data.append((campaign, outputs, errors, trials))
    total = sum(len(trials) for _, _, _, trials in data)
    done = 0
    records = []
    counts = {campaign.name: Counter() for campaign in campaigns}
    unknown = Counter()

    for campaign, outputs, errors, trials in data:
        progress(done, total, "Loading IR: " + campaign.name)
        llfi = campaign / "llfi"
        golden = output(llfi / "baseline" / "golden_std_output")
        instructions = indexed_instructions(llfi / "program-llfi_index.ll")
        for trial in trials:
            error = errors[trial].read_text(errors="replace").strip() if trial in errors else ""
            # Errors take precedence. Only successful runs with differing output
            # are SDCs; report missing output or unrecognized errors separately.
            if error:
                if "crash" not in error.lower() and "hang" not in error.lower():
                    unknown[campaign.name] += 1
            elif trial not in outputs:
                unknown[campaign.name] += 1
            elif output(outputs[trial]) != golden:
                fault = llfi / "llfi_stat_output" / ("llfi.stat.fi.injectedfaults." + trial + ".txt")
                indices = re.findall(r"\bfi_index=(\d+)", fault.read_text())
                if len(indices) != 1 or int(indices[0]) not in instructions:
                    raise ValueError("Expected one mapped injection for {} trial {}".format(campaign.name, trial))
                index = int(indices[0])
                instruction = instructions[index]
                category = site(instruction)
                counts[campaign.name][category] += 1
                records.append((campaign.name, trial, category, index, instruction))
            done += 1
            if done % 20 == 0 or done == total:
                progress(done, total, campaign.name)
    sys.stderr.write("\n")

    # Print counts and the actual trial records, including evidence from the IR.
    categories = sorted({category for count in counts.values() for category in count})
    save_table(counts, categories, args.table, unknown)
    print("Table image saved to {}".format(args.table))
    print("SDC counts by injection site and campaign:")
    print("Injection site | " + " | ".join(counts) + " | Total")
    for category in categories:
        values = [count[category] for count in counts.values()]
        print("{} | {} | {}".format(category, " | ".join(map(str, values)), sum(values)))
    totals = [sum(count.values()) for count in counts.values()]
    print("Total | {} | {}".format(" | ".join(map(str, totals)), sum(totals)))
    print("\nSDC trials (campaign | trial | site | fi_index | instruction):")
    for record in records:
        print(" | ".join(map(str, record)))
    if unknown:
        print("\nUnknown outcomes (not counted as SDCs):")
        for campaign, count in unknown.items():
            print("{}: {}".format(campaign, count))
        return 1
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError) as error:
        print("\nCannot analyze campaigns: " + str(error), file=sys.stderr)
        sys.exit(1)
