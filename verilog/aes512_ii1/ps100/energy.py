"""Normalize a Vivado vectorless estimate to the PS100 self-test workload."""
import csv
import re
import sys
from pathlib import Path

report = Path(sys.argv[1] if len(sys.argv)>1 else "reports/power.rpt").read_text()
with Path(sys.argv[2] if len(sys.argv)>2 else "events.csv").open(encoding="utf-8-sig") as f:
    rows = list(csv.DictReader(f))

def watts(label):
    match = re.search(r"^\|\s*" + re.escape(label) + r"\s*\|\s*([0-9.]+)\s*\|", report, re.M)
    if not match:
        raise ValueError(label)
    return float(match[1])

def delta(name):
    return int(rows[-1][name]) - int(rows[0][name])

seconds = delta("ms") / 1000
runs = delta("finished")
if delta("failed") or delta("resets") or delta("mismatch") or runs <= 0:
    raise ValueError("Expected successful uninterrupted runs")
rate = 100e6 * 512
period = (2**20 + 19) / 100e6  # t=0 through N+17 plus one done cycle
print(f"Observation: {seconds:.3f} s, {runs} complete 64 MiB runs")
print("Scope | W | pJ/bit | nJ/block | mJ/run | J/window | Gbit/s/W")
for label in ("Total On-Chip Power (W)", "Dynamic (W)", "Device Static (W)", "dut"):
    p = watts(label)
    print(f"{label} | {p:.3f} | {p*1e12/rate:.2f} | {p*128e9/rate:.3f} | {p*period*1e3:.3f} | {p*seconds:.3f} | {rate/1e9/p:.2f}")
