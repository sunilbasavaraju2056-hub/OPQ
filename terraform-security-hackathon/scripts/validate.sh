#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
terraform -chdir=terraform fmt -check -recursive || fail=1
terraform -chdir=terraform init -backend=false >/dev/null
terraform -chdir=terraform validate || fail=1

if grep -R -E 'acl[[:space:]]*=[[:space:]]*"public-read"|block_public_acls[[:space:]]*=[[:space:]]*false|block_public_policy[[:space:]]*=[[:space:]]*false|ignore_public_acls[[:space:]]*=[[:space:]]*false|restrict_public_buckets[[:space:]]*=[[:space:]]*false' -n terraform; then echo 'FAIL: insecure S3 public access settings remain'; fail=1; fi
if grep -R -E 'Action[[:space:]]*=[[:space:]]*"\*"|Resource[[:space:]]*=[[:space:]]*"\*"|Action[[:space:]]*:[[:space:]]*"\*"|Resource[[:space:]]*:[[:space:]]*"\*"' -n terraform; then echo 'FAIL: excessive IAM wildcard remains'; fail=1; fi
if grep -R -E 'cidr_blocks[[:space:]]*=[[:space:]]*\["0\.0\.0\.0/0"\]' -n terraform/security_groups.tf; then echo 'FAIL: unrestricted security group ingress or egress remains'; fail=1; fi
if grep -R -E 'encrypted[[:space:]]*=[[:space:]]*false|http_tokens[[:space:]]*=[[:space:]]*"optional"|monitoring[[:space:]]*=[[:space:]]*false' -n terraform/compute.tf; then echo 'FAIL: EC2 encryption/metadata/monitoring setting remains insecure'; fail=1; fi
if grep -R -E 'AKIAIOSFODNN7EXAMPL|wJalrXUtnFEMI/SYNTHETIC/NOT-A-REAL-KEY' -n terraform; then echo 'FAIL: seeded dummy credentials remain'; fail=1; fi
if [[ $fail -eq 0 ]]; then echo 'VALIDATION PASSED'; exit 0; fi
echo 'VALIDATION FAILED' >&2
exit 1
