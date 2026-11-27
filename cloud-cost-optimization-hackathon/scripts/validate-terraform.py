#!/usr/bin/env python3
from pathlib import Path
import csv
import sys

root = Path(__file__).resolve().parents[1]
fail = []
required_billing = {
    "monthly-cost-report.csv": {"billing_period","resource_id","resource_type","environment","region","monthly_cost","currency"},
    "resource-utilization.csv": {"resource_id","resource_type","average_cpu_utilization","average_memory_utilization","average_network_utilization","active_hours","total_hours"},
    "cost-breakdown.csv": {"service_name","monthly_cost","percentage_of_total","environment"},
    "resource-inventory.csv": {"resource_id","resource_type","environment","instance_type","storage_size","status","monthly_cost","tags"},
}
for filename, required in required_billing.items():
    path = root / "billing" / filename
    try:
        with path.open(newline="") as f:
            reader = csv.DictReader(f)
            missing = required - set(reader.fieldnames or [])
            rows = list(reader)
            if missing:
                fail.append(f"{filename}: missing columns {sorted(missing)}")
            if not rows:
                fail.append(f"{filename}: no data rows")
    except Exception as exc:
        fail.append(f"{filename}: {exc}")

try:
    with (root / "billing/monthly-cost-report.csv").open(newline="") as f:
        rows = list(csv.DictReader(f))
        total = sum(float(r["monthly_cost"]) for r in rows)
        if abs(total - 1405.0) > 0.01:
            fail.append(f"billing total mismatch: {total:.2f}")
except Exception as exc:
    fail.append(str(exc))

with (root / "billing/cost-breakdown.csv").open(newline="") as f:
    breakdown = list(csv.DictReader(f))
breakdown_total = sum(float(r["monthly_cost"]) for r in breakdown)
if abs(breakdown_total - 1405.0) > 0.01:
    fail.append(f"breakdown total mismatch: {breakdown_total:.2f}")

try:
    with (root / "billing/monthly-cost-report.csv").open(newline="") as f:
        billing_ids = {r["resource_id"] for r in csv.DictReader(f)}
    with (root / "billing/resource-utilization.csv").open(newline="") as f:
        utilization_ids = {r["resource_id"] for r in csv.DictReader(f)}
    with (root / "billing/resource-inventory.csv").open(newline="") as f:
        inventory_ids = {r["resource_id"] for r in csv.DictReader(f)}
    for name, ids in [("utilization", utilization_ids), ("inventory", inventory_ids)]:
        missing = billing_ids - ids
        extra = ids - billing_ids
        if missing or extra:
            fail.append(f"{name} resource ID mismatch; missing={sorted(missing)}, extra={sorted(extra)}")
except Exception as exc:
    fail.append(str(exc))

if fail:
    for message in fail:
        print(f"FAIL: {message}")
    sys.exit(1)
print("PASS: CSV structure, totals, breakdown, and resource IDs are consistent")
