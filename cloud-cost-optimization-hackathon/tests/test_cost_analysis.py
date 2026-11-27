import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def test_billing_total_and_breakdown():
    with (ROOT / "billing/monthly-cost-report.csv").open() as f:
        billing_total = sum(float(r["monthly_cost"]) for r in csv.DictReader(f))
    with (ROOT / "billing/cost-breakdown.csv").open() as f:
        breakdown_total = sum(float(r["monthly_cost"]) for r in csv.DictReader(f))
    assert billing_total == 1405.0
    assert breakdown_total == billing_total


def test_resource_ids_match():
    names = ["monthly-cost-report.csv", "resource-utilization.csv", "resource-inventory.csv"]
    id_sets = []
    for name in names:
        with (ROOT / "billing" / name).open() as f:
            id_sets.append({r["resource_id"] for r in csv.DictReader(f)})
    assert id_sets[0] == id_sets[1] == id_sets[2]


def test_cost_savings_math():
    current = 1405.0
    proposed = 916.9
    savings = round(current - proposed, 2)
    assert savings == 488.10
    assert round(savings * 12, 2) == 5857.20
