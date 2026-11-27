#!/usr/bin/env python3
import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
UTIL = ROOT / "billing/resource-utilization.csv"
OUT = ROOT / "reports/utilization-analysis.md"

with UTIL.open(newline="") as f:
    rows = list(csv.DictReader(f))

idle = []
low = []
continuous = []
for row in rows:
    cpu = float(row["average_cpu_utilization"])
    mem = float(row["average_memory_utilization"])
    net = float(row["average_network_utilization"])
    active = int(row["active_hours"])
    total = int(row["total_hours"])
    if cpu == 0 and mem == 0 and net < 2:
        idle.append(row)
    if cpu < 15:
        low.append(row)
    if active == total:
        continuous.append(row)

lines = ["# Utilization Analysis", "", "## Idle or nearly idle"]
lines += [f"- {r['resource_id']} ({r['resource_type']})" for r in idle] or ["- None"]
lines += ["", "## Low CPU utilization (<15%)"]
lines += [f"- {r['resource_id']}: {r['average_cpu_utilization']}% CPU" for r in low]
lines += ["", "## Resources active 24/7"]
lines += [f"- {r['resource_id']} ({r['resource_type']})" for r in continuous]
OUT.write_text("\n".join(lines) + "\n")
print(f"PASS: {len(rows)} utilization records analyzed")
print(f"Report: {OUT}")
