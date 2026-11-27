#!/usr/bin/env python3
import csv
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BILLING = ROOT / "billing/monthly-cost-report.csv"
UTIL = ROOT / "billing/resource-utilization.csv"
OUT = ROOT / "reports/current-cost-analysis.md"

with BILLING.open(newline="") as f:
    costs = list(csv.DictReader(f))
with UTIL.open(newline="") as f:
    utilization = {row["resource_id"]: row for row in csv.DictReader(f)}

total = sum(float(row["monthly_cost"]) for row in costs)
by_service = defaultdict(float)
by_environment = defaultdict(float)
for row in costs:
    by_service[row["resource_type"]] += float(row["monthly_cost"])
    by_environment[row["environment"]] += float(row["monthly_cost"])

ranked = sorted(costs, key=lambda r: float(r["monthly_cost"]), reverse=True)
lines = [
    "# Current Cost Analysis",
    "",
    f"**Total monthly expenditure (simulated): ${total:,.2f}**",
    "",
    "## Cost by service",
]
for name, amount in sorted(by_service.items(), key=lambda x: x[1], reverse=True):
    lines.append(f"- {name}: ${amount:,.2f}")
lines += ["", "## Cost by environment"]
for name, amount in sorted(by_environment.items(), key=lambda x: x[1], reverse=True):
    lines.append(f"- {name}: ${amount:,.2f}")
lines += ["", "## Highest-cost resources"]
for row in ranked:
    lines.append(f"- {row['resource_id']}: ${float(row['monthly_cost']):,.2f} ({row['resource_type']}, {row['environment']})")
lines += ["", "## Low-utilization indicators"]
for row in ranked:
    u = utilization.get(row["resource_id"])
    if u:
        cpu = float(u["average_cpu_utilization"])
        network = float(u["average_network_utilization"])
        if cpu < 15 or network < 2:
            lines.append(f"- {row['resource_id']}: CPU {cpu:.1f}%, network {network:.1f}%, active hours {u['active_hours']}/{u['total_hours']}")

OUT.parent.mkdir(parents=True, exist_ok=True)
OUT.write_text("\n".join(lines) + "\n")
print(f"PASS: analyzed {len(costs)} resources; total = ${total:,.2f}")
print(f"Report: {OUT}")
