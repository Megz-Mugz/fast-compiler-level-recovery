import csv
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "characterize_results.py"


class CharacterizeResultsTest(unittest.TestCase):
    def test_campaigns_and_incomplete_trials(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            llfi = root / "nested" / "campaign" / "llfi"
            for name in ("baseline", "std_output", "error_output"):
                (llfi / name).mkdir(parents=True)
            (llfi / "baseline/golden_std_output").write_bytes(b"golden")
            for trial, content in {"0-0": b"golden", "0-2": b"wrong",
                                   "1-3": b"golden", "1-4": b"golden"}.items():
                (llfi / "std_output" / ("std_outputfile-run-" + trial)).write_bytes(content)
            for trial, message in {"1-3": "Program crashed", "1-4": "Program hang",
                                   "2-9": "other failure"}.items():
                (llfi / "error_output" / ("errorfile-run-" + trial)).write_text(message)
            (llfi / "std_output/unrelated").write_text("ignore")
            report = root / "report.csv"
            result = subprocess.run([sys.executable, str(SCRIPT), str(root), "--output", str(report)],
                                    stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True)
            self.assertEqual(result.returncode, 1)
            with report.open(newline="") as report_file:
                rows = list(csv.DictReader(report_file))
            self.assertEqual(len(rows), 1)
            for category in ("SDC", "Crash", "Benign", "Hang", "Unknown"):
                self.assertEqual(rows[0][category + " count"], "1")
            self.assertEqual(rows[0]["Total FI runs"], "5")
            self.assertEqual(rows[0]["Status"], "Unknown outcomes")

    def test_skips_named_directories(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for name in ("exp-1/campaign", "nested/SOFT TRASH/campaign", "exp-10"):
                (root / name / "llfi").mkdir(parents=True)

            result = subprocess.run([sys.executable, str(SCRIPT), directory],
                                    stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                                    universal_newlines=True)
            self.assertEqual(result.returncode, 1)
            with (root / "results.csv").open(newline="") as report_file:
                rows = list(csv.DictReader(report_file))
            self.assertEqual([row["Campaign"] for row in rows], [str(root / "exp-10")])

            skipped = root / "exp-1/campaign/llfi"
            result = subprocess.run([sys.executable, str(SCRIPT), str(skipped)],
                                    stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                                    universal_newlines=True)
            self.assertEqual(result.returncode, 1)
            self.assertIn("No LLTFI campaign directories found", result.stdout)
            self.assertFalse((skipped / "results.csv").exists())

    def test_missing_baseline_is_reported(self):
        with tempfile.TemporaryDirectory() as directory:
            (Path(directory) / "campaign/llfi").mkdir(parents=True)
            result = subprocess.run([sys.executable, str(SCRIPT), directory],
                                    stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True)
            self.assertEqual(result.returncode, 1)
            self.assertIn("missing golden output", result.stdout)


if __name__ == "__main__":
    unittest.main()
