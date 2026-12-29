"""Summarize stable USER1 endpoints from observe.tcl output or events.csv."""
import csv
import sys
from pathlib import Path

lines = Path(sys.argv[1] if len(sys.argv) > 1 else "events.csv").read_text(encoding="utf-8-sig").splitlines()
start = next(i for i, line in enumerate(lines) if line.startswith("ms,loss,"))
rows = [{k: int(v) for k, v in row.items()} for row in csv.DictReader(lines[start:]) if row["ms"].isdigit()]
if len(rows) < 4:
    raise SystemExit("Need at least four samples")
last = rows[-1]
if any({k:v for k,v in r.items() if k != "ms"} != {k:v for k,v in last.items() if k != "ms"} for r in rows[-3:]):
    raise SystemExit("Unstable final snapshot. Repeat the readout.")
print(len(rows), "samples over", last["ms"] - rows[0]["ms"], "ms")
print("Losses during polling pause", rows[3]["loss"] - rows[2]["loss"])
print("Rising resets", last["rises"], "matched", last["matched"], "cleared done", last["cleared"])
print("Completed", last["finished"], "failed", last["failed"], "bad beats", last["mismatch"])
if last["failed"] or last["mismatch"] or last["flags"] != 131:
    raise SystemExit("Check hardware status")
if last["loss"]:
    print("Clock lock losses recorded", last["loss"])
