#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p reports
terraform -chdir=terraform fmt -check -recursive
terraform -chdir=terraform init -backend=false >/dev/null
terraform -chdir=terraform validate

if command -v checkov >/dev/null 2>&1; then checkov -d terraform -o json > reports/checkov-initial.json || true; fi
if command -v tflint >/dev/null 2>&1; then tflint --chdir terraform --format json > reports/tflint-initial.json || true; fi
if command -v trivy >/dev/null 2>&1; then trivy config --format json --output reports/trivy-config-initial.json terraform || true; fi
