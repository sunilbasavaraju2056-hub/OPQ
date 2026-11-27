#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
terraform -chdir=terraform init -backend=false
terraform -chdir=terraform plan -refresh=false -out=terraform/hackathon.tfplan
