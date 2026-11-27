# THE CLOUD COST CHALLENGE

## Analyze. Optimize. Save.

ACME Technologies has experienced rising simulated monthly cloud expenditure. Participants receive infrastructure definitions, fictional billing datasets, utilization data, and architecture documentation. The goal is to identify evidence-backed optimization opportunities and estimate savings without provisioning real infrastructure.

## Participant Tasks

1. Clone the repository.
2. Review architecture documentation.
3. Analyze the monthly billing report.
4. Identify the highest-cost resources.
5. Analyze resource utilization.
6. Identify unused and over-provisioned resources.
7. Review Terraform configurations.
8. Investigate all cost optimization opportunities.
9. Update Terraform configurations where appropriate.
10. Run Terraform formatting and validation.
11. Calculate estimated savings.
12. Prepare a cost optimization report.
13. Explain operational and reliability risks.

Do not delete or shut down resources without verifying dependencies, retention requirements, and business needs.

## Local Commands

```bash
cd cloud-cost-optimization-hackathon
python3 scripts/cost-analysis.py
python3 scripts/utilization-analysis.py
python3 scripts/savings-calculator.py
python3 scripts/validate-terraform.py
python3 -m pytest -q tests

terraform -chdir=infrastructure fmt -check -recursive
terraform -chdir=infrastructure init -backend=false
terraform -chdir=infrastructure validate
terraform -chdir=infrastructure plan -refresh=false
```

No AWS account or credentials are needed. `plan -refresh=false` prevents live state refresh, but do not run `apply`.

## Output

Reports are generated in `reports/`:

- `current-cost-analysis.md`
- `utilization-analysis.md`
- `optimization-savings.md`

Every result is a fictional estimate based on supplied CSV data and documented assumptions.
