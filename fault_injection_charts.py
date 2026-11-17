"""Plot fault-injection outcomes from results.csv."""

import csv
import math
from pathlib import Path

import matplotlib
matplotlib.use("Agg")  # Save images without requiring a graphical display.
import matplotlib.pyplot as plt
from matplotlib.ticker import MultipleLocator, PercentFormatter
import numpy as np

output_dir = Path(__file__).resolve().parent
methods = ["Normal", "DMR", "TMR"]
colors = {"Normal": "#DCE6ED", "DMR": "#E8C79E", "TMR": "#8BC4C6"}
benchmark_labels = {
    "basicmath_small": "Basicmath",
    "heffte": "heFFTe",
    "lulesh": "LULESH",
    "qsort_large": "Quicksort",
    "stringsearch_small": "Stringsearch",
}

# Read each campaign's benchmark and method from its directory name.
results = {}
with (output_dir / "results.csv").open(newline="") as csv_file:
    for row in csv.DictReader(csv_file):
        campaign = Path(row["Campaign"]).name.rsplit("-", 1)[0]
        method = "Normal"
        for suffix, name in [("_dmr", "DMR"), ("_tmr", "TMR")]:
            if campaign.endswith(suffix):
                campaign = campaign[:-len(suffix)]
                method = name
                break
        if row["Status"] != "OK":
            raise ValueError("Campaign is not OK: " + row["Campaign"])
        total = int(row["Total FI runs"])
        if total <= 0:
            raise ValueError("Total runs must be positive: " + row["Campaign"])
        if method in results.setdefault(campaign, {}):
            raise ValueError("Duplicate campaign: {} {}".format(campaign, method))
        results[campaign][method] = {
            "masked": int(row["Benign count"]),
            "sdc": int(row["SDC count"]),
            "total": total,
        }
        if any(not 0 <= results[campaign][method][outcome] <= total
               for outcome in ("masked", "sdc")):
            raise ValueError("Outcome count outside total runs: " + row["Campaign"])

benchmarks = list(results)
for benchmark in benchmarks:
    if set(results[benchmark]) != set(methods):
        raise ValueError("Missing methods for benchmark: " + benchmark)
if not benchmarks:
    raise ValueError("No campaigns found in results.csv")


def wilson_interval(count, total):
    """Return the lower and upper 95% Wilson bounds as percentages."""
    z = 1.959963984540054
    p = count / total
    denominator = 1 + z * z / total
    center = (p + z * z / (2 * total)) / denominator
    half_width = z * math.sqrt(p * (1 - p) / total + z * z / (4 * total * total)) / denominator
    lower = 0.0 if count == 0 else max(0, (center - half_width) * 100)
    upper = 100.0 if count == total else min(100, (center + half_width) * 100)
    return lower, upper


def save_chart(outcome, title, ylabel, filename):
    # Place the three bars side by side for each benchmark.
    x = np.arange(len(benchmarks))
    width = 0.25
    fig, ax = plt.subplots(figsize=(12, 6.5))
    highest_bound = 0
    for offset, method in enumerate(methods):
        percentages = []
        lower_errors = []
        upper_errors = []
        for benchmark in benchmarks:
            data = results[benchmark][method]
            percentage = data[outcome] / data["total"] * 100
            lower, upper = wilson_interval(data[outcome], data["total"])
            highest_bound = max(highest_bound, upper)
            percentages.append(percentage)
            lower_errors.append(max(0, percentage - lower))
            upper_errors.append(max(0, upper - percentage))
        positions = x + (offset - 1) * width
        ax.bar(positions, percentages, width,
               label=method, color=colors[method], edgecolor="black", linewidth=0.9,
               yerr=[lower_errors, upper_errors], capsize=3,
               error_kw={"elinewidth": 1, "capthick": 1, "ecolor": "black"})
        for position, percentage, error in zip(positions, percentages, upper_errors):
            ax.annotate("{:.1f}".format(percentage), (position, percentage + error),
                        xytext=(0, 4), textcoords="offset points",
                        ha="center", va="bottom", fontsize=8, color="black")

    ax.set_title(title, fontsize=15, fontweight="bold", pad=48)
    ax.set_ylabel(ylabel, fontsize=12, labelpad=10)
    ax.set_xlabel("Benchmark", fontsize=12, labelpad=10)
    ax.set_xticks(x)
    ax.set_xticklabels([benchmark_labels.get(name, name.replace("_", " "))
                        for name in benchmarks])
    # Give SDC a tighter scale, while keeping every confidence interval visible.
    ax.set_ylim(0, max(55, highest_bound * 1.15) if outcome == "sdc" else 110)
    ax.yaxis.set_major_locator(MultipleLocator(10 if outcome == "sdc" else 20))
    ax.yaxis.set_major_formatter(PercentFormatter(xmax=100, decimals=0))
    ax.tick_params(axis="both", labelsize=10, colors="black")
    ax.set_axisbelow(True)
    ax.grid(axis="y", color="#dddddd", linewidth=0.8)
    for spine in ax.spines.values():
        spine.set_color("black")
        spine.set_linewidth(1)
    ax.legend(loc="lower center", bbox_to_anchor=(0.5, 1.01), ncol=3,
              frameon=False, fontsize=10)
    fig.text(0.5, 0.01, "Error bars: 95% Wilson confidence intervals",
             ha="center", fontsize=9, color="#444444")
    fig.tight_layout(rect=(0, 0.04, 1, 1))
    fig.savefig(str(output_dir / filename), dpi=150)
    plt.close(fig)


# Benign outcomes are counted as masked faults.
save_chart("masked", "Masked faults by benchmark", "Masked faults (%)",
           "masked_faults.png")
save_chart("sdc", "Silent data corruption by benchmark", "Observed SDC rate (%)",
           "sdc_probability.png")
