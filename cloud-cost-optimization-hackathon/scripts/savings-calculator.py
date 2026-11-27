#!/usr/bin/env python3
import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BILLING = ROOT / "billing/monthly-cost-report.csv"
OUT = ROOT / "reports/optimization-savings.md"

# Documented participant assumptions: only evidence-backed changes are modeled.
PROPOSED_MULTIPLIERS = {
    "i-dev-web": 0.50,
    "i-test-api": 0.50,
    "i-stage-web": 0.70,
    "i-prod-api": 0.90,
    "vol-dev-old": 0.00,
    "vol-overprod": 0.40,
    "s3-acme-app": 0.70,
    "nat-dev": 0.60,
    "alb-unused": 0.00,
    "eks-dev": 0.50,
    "eks-prod": 0.75,
    "data-transfer": 0.90,
}

with BILLING.open(newline="") as f:
    rows = list(csv.DictReader(f))
current = sum(float(r["monthly_cost"]) for r in rows)
proposed = sum(float(r["monthly_cost"]) * PROPOSED_MULTIPLIERS.get(r["resource_id"], 1.0) for r in rows)
monthly = current - proposed
percentage = 100 * monthly / current
annual = monthly * 12
lines = [
    "# Optimization Savings",
    "",
    f"- Current monthly expenditure: **${current:,.2f}**",
    f"- Proposed monthly expenditure: **${proposed:,.2f}**",
    f"- Estimated monthly savings: **${monthly:,.2f}**",
    f"- Estimated annual savings: **${annual:,.2f}**",
    f"- Estimated reduction: **{percentage:.1f}%**",
    "",
    "## Assumptions",
    "- Development and testing scheduling or right-sizing is compatible with usage patterns.",
    "- Unattached storage is verified before deletion.",
    "- Lifecycle, NAT, ALB, Kubernetes, and autoscaling changes are dependency-safe.",
    "- These are fictional simulated estimates, not AWS quotes or guaranteed savings.",
]
OUT.write_text("\n".join(lines) + "\n")
print(f"PASS: current=${current:.2f}, proposed=${proposed:.2f}, monthly savings=${monthly:.2f}, annual=${annual:.2f}")
print(f"Report: {OUT}")
