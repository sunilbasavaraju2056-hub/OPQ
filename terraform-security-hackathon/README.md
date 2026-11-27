# Terraform Security Hackathon

This repository contains a synthetic AWS infrastructure scenario for offline Terraform security review. It deliberately seeds misconfigurations and must not be provisioned against a real account.

## Prerequisites

- Terraform 1.6+
- Optional: Checkov, TFLint, Trivy
- Bash

## Local Commands

```bash
cd OPQ/terraform-security-hackathon
chmod +x scripts/*.sh

terraform -chdir=terraform fmt -check -recursive
terraform -chdir=terraform init -backend=false
terraform -chdir=terraform validate
./scripts/scan.sh
./scripts/validate.sh

# Offline plan only; do not apply
./scripts/plan.sh
```

No AWS credentials are required because resource creation is not performed.

## Participant Workflow

1. Clone the repository.
2. Inspect the Terraform files and architecture.
3. Execute `terraform fmt -check`.
4. Execute `terraform validate`.
5. Run Checkov against the repository.
6. Run TFLint.
7. Run Trivy configuration scanning.
8. Identify and classify security misconfigurations.
9. Fix the Terraform code.
10. Re-run all scanners.
11. Compare initial and final reports.
12. Explain the resulting security improvements.

Example scans:

```bash
checkov -d terraform
trivy config terraform
cd terraform && tflint
```

## Submission

Submit corrected `.tf` files, IAM changes, network/storage corrections, initial and final reports, validation output, remediation documentation, and an architecture diagram. Do not include AWS credentials or apply the infrastructure.
