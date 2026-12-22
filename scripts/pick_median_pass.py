#!/usr/bin/env python3
"""Write all_passes.csv, and copy the median-throughput pass of each test to its standard file name."""
import csv
import re
import shutil
import sys
from collections import defaultdict
from pathlib import Path

out = Path(sys.argv[1])
cpu = re.search(r"^\| CPU \| (.*) \|$", (out / "versions.md").read_text(), re.M)[1]
tests = defaultdict(list)
for path in sorted(out.glob("*t/passes/*.txt")):
    db, clients, tls, run = re.fullmatch(r"(\w+?)_(\d)threads(_tls)?_pass(\d+)", path.stem).groups()
    totals = re.search(r"^Totals\s+(.*)$", path.read_text(), re.M)
    if totals:
        ops, _, _, avg, p50, p99, p999, _ = map(float, totals[1].split())
        tests[path.parent.parent, db, int(clients), tls or ""].append((ops, avg, p50, p99, p999, int(run), path))

with open(out / "all_passes.csv", "w", newline="") as f:
    writer = csv.writer(f, lineterminator="\n")
    writer.writerow("cpu server_threads database tls client_threads pass ops_per_sec avg_ms p50_ms p99_ms p999_ms used".split())
    for (folder, db, clients, tls), runs in sorted(tests.items()):
        median = sorted(runs)[(len(runs) - 1) // 2]
        shutil.copy(median[-1], folder / f"{db}_benchmarks_{clients}threads{tls}.txt")
        for ops, avg, p50, p99, p999, run, _ in sorted(runs, key=lambda r: r[5]):
            writer.writerow([cpu, folder.name[:-1], db, "yes" if tls else "no", clients, run, ops, avg, p50, p99, p999,
                             "yes" if run == median[5] else "no"])
