"""Plot fault-injection outcomes from results.csv."""

import csv
import math
import re
from pathlib import Path

import matplotlib
matplotlib.use("Agg")  # Save images without requiring a graphical display.
import matplotlib.pyplot as plt
from matplotlib.patches import Patch
from matplotlib.ticker import MultipleLocator, PercentFormatter


ROOT = Path(__file__).resolve().parent

# Dict order determines bar order within each optimization group.
# selective-tmr is last, so it appears at the far right.
METHODS = {
    "baseline": ("Normal", "#DCE6ED", None),
    "dmr": ("DMR", "#E8C79E", None),
    "tmr": ("TMR", "#8BC4C6", None),
    "tmr_with_crash": ("TMR with crash", "#8BC4C6", "///"),
    "selective-tmr": ("Selective TMR", "#B7A0D2", None),
}

OPT_LEVELS = ("O0", "O2", "O3")
OPT_ORDERS = ("before", "after")

BENCHMARK_LABELS = {
    "basicmath_small": "Basicmath",
    "heffte": "heFFTe",
    "lulesh": "LULESH",
    "qsort_large": "Quicksort",
    "stringsearch_small": "Stringsearch",
}

CAMPAIGN_NAME = re.compile(
    r"(?P<benchmark>.+)_(?P<method>"
    r"selective-tmr|tmr_with_crash|baseline|dmr|tmr)"
    r"_(?P<level>O[023])_(?P<order>before|after)-\d{8}T\d{6}Z"
)


def read_results(csv_path):
    results = {}

    with csv_path.open(newline="") as csv_file:
        for row in csv.DictReader(csv_file):
            campaign = row["Campaign"]
            match = CAMPAIGN_NAME.fullmatch(Path(campaign).name)

            if match is None:
                raise ValueError("Unrecognized campaign name: " + campaign)

            benchmark, method, level, order = match.groups()

            # Fold selective campaigns into their base benchmark. For example,
            # basicmath_small_selective_tmr becomes benchmark=basicmath_small
            # and method=selective-tmr.
            if benchmark.endswith("_selective"):
                benchmark = benchmark[:-len("_selective")]
                if method == "tmr":
                    method = "selective-tmr"

            key = order, benchmark, level, method

            if key in results:
                raise ValueError(
                    "Duplicate campaign configuration: " + campaign
                )

            status = row["Status"]
            incomplete = status.startswith("Incomplete (")

            if status != "OK" and not incomplete:
                raise ValueError(
                    "Campaign has unusable results: "
                    + campaign
                    + " ("
                    + status
                    + ")"
                )

            total = int(row["Total FI runs"])
            counts = {
                "masked": int(row["Benign count"]),
                "sdc": int(row["SDC count"]),
            }

            if total <= 0 or any(
                not 0 <= count <= total for count in counts.values()
            ):
                raise ValueError("Invalid trial counts: " + campaign)

            results[key] = counts, total, incomplete

    if not results:
        raise ValueError("No campaigns found in " + str(csv_path))

    return results


def wilson_interval(count, total):
    """Return the lower and upper 95% Wilson bounds as percentages."""
    z = 1.959963984540054
    p = count / total
    denominator = 1 + z * z / total
    center = (p + z * z / (2 * total)) / denominator
    half_width = (
        z
        * math.sqrt(
            p * (1 - p) / total
            + z * z / (4 * total * total)
        )
        / denominator
    )

    lower = 0.0 if count == 0 else max(0, (center - half_width) * 100)
    upper = 100.0 if count == total else min(100, (center + half_width) * 100)

    return lower, upper


def save_chart(
    results,
    benchmarks,
    order,
    outcome,
    title,
    ylabel,
    ylim,
    path,
):
    columns = min(3, len(benchmarks))
    rows = math.ceil(len(benchmarks) / columns)

    fig, axes = plt.subplots(
        rows,
        columns,
        figsize=(6 * columns, 3.65 * rows + 1.1),
        sharey=True,
        squeeze=False,
    )

    width = 0.19
    has_incomplete = False
    has_missing = False

    for ax, benchmark in zip(axes.flat, benchmarks):
        for level_index, level in enumerate(OPT_LEVELS):
            for method_index, (method, (_, color, hatch)) in enumerate(
                METHODS.items()
            ):
                x = (
                    level_index
                    + (
                        method_index - (len(METHODS) - 1) / 2
                    ) * width
                )

                data = results.get((order, benchmark, level, method))

                if data is None:
                    has_missing = True
                    ax.annotate(
                        "N/A",
                        (x, 0),
                        xytext=(0, 4),
                        textcoords="offset points",
                        ha="center",
                        va="bottom",
                        fontsize=8,
                        color="#555555",
                    )
                    continue

                counts, total, incomplete = data
                count = counts[outcome]
                percentage = count / total * 100
                lower, upper = wilson_interval(count, total)

                ax.bar(
                    x,
                    percentage,
                    width,
                    color=color,
                    hatch=hatch,
                    edgecolor="black",
                    linewidth=0.9,
                    yerr=[
                        [max(0, percentage - lower)],
                        [max(0, upper - percentage)],
                    ],
                    capsize=3,
                    error_kw={
                        "elinewidth": 1,
                        "capthick": 1,
                        "ecolor": "black",
                    },
                )

                has_incomplete |= incomplete
                label = f"{percentage:.1f}" + ("*" if incomplete else "")

                ax.annotate(
                    label,
                    (x, upper),
                    xytext=(0, 4),
                    textcoords="offset points",
                    ha="center",
                    va="bottom",
                    fontsize=8,
                    color="black",
                )

        ax.set_title(
            BENCHMARK_LABELS.get(
                benchmark,
                benchmark.replace("_", " "),
            ),
            fontsize=12,
            fontweight="bold",
        )
        ax.set_xticks(range(len(OPT_LEVELS)))
        ax.set_xticklabels(OPT_LEVELS)
        ax.set_xlim(-0.5, len(OPT_LEVELS) - 0.5)
        ax.set_ylim(0, ylim)
        ax.yaxis.set_major_locator(
            MultipleLocator(10 if outcome == "sdc" else 20)
        )
        ax.yaxis.set_major_formatter(
            PercentFormatter(xmax=100, decimals=0)
        )
        ax.tick_params(axis="both", labelsize=10, colors="black")
        ax.set_axisbelow(True)
        ax.grid(axis="y", color="#dddddd", linewidth=0.8)

    for ax in list(axes.flat)[len(benchmarks):]:
        ax.set_visible(False)

    fig.suptitle(
        f"{title} · Optimization {order} redundancy",
        fontsize=16,
        fontweight="bold",
        y=0.98,
    )
    fig.text(
        0.012,
        0.48,
        ylabel,
        rotation="vertical",
        ha="center",
        va="center",
        fontsize=12,
    )

    handles = [
        Patch(
            facecolor=color,
            edgecolor="black",
            hatch=hatch,
            label=label,
        )
        for label, color, hatch in METHODS.values()
    ]

    fig.legend(
        handles=handles,
        loc="upper center",
        bbox_to_anchor=(0.5, 0.94),
        ncol=len(METHODS),
        frameon=False,
        fontsize=10,
    )

    notes = ["Error bars: 95% Wilson confidence intervals"]

    if has_incomplete:
        notes.append("* Incomplete campaign (observed trials)")
    if has_missing:
        notes.append("N/A: No campaign in CSV")

    fig.text(
        0.5,
        0.022,
        "   ·   ".join(notes),
        ha="center",
        fontsize=9,
        color="#444444",
    )

    fig.tight_layout(rect=(0.025, 0.06, 1, 0.87), h_pad=1.7)
    fig.savefig(path, dpi=150)
    plt.close(fig)

    print(f"Saved chart: {path}")


def main():
    results = read_results(ROOT / "results.csv")
    benchmarks = sorted(
        {benchmark for _, benchmark, _, _ in results}
    )

    output_dir = ROOT / "charts"
    output_dir.mkdir(exist_ok=True)

    # Use the same scale for before and after for each outcome.
    sdc_upper = max(
        wilson_interval(counts["sdc"], total)[1]
        for counts, total, _ in results.values()
    )

    for order in OPT_ORDERS:
        save_chart(
            results,
            benchmarks,
            order,
            "masked",
            "Masked faults",
            "Masked faults (%)",
            110,
            output_dir / f"masked_faults_{order}.png",
        )
        save_chart(
            results,
            benchmarks,
            order,
            "sdc",
            "Silent data corruption",
            "Observed SDC rate (%)",
            max(55, sdc_upper * 1.15),
            output_dir / f"sdc_probability_{order}.png",
        )


if __name__ == "__main__":
    main()