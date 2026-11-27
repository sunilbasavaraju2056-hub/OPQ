#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
patterns=(
  'AKIAIOSFODNN7EXAMPL'
  'wJalrXUtnFEMI/SYNTHETIC/NOT-A-REAL-KEY'
  'ghp_[A-Za-z0-9]*SYNTHETIC[A-Za-z0-9]*'
  'DUMMY_GIT_DB_PASSWORD'
  'BEGIN SYNTHETIC TEST PRIVATE KEY'
)
for pattern in "${patterns[@]}"; do
  if git grep -I -E "$pattern" HEAD >/dev/null 2>&1; then echo "FAIL: seeded value remains in current HEAD: $pattern"; fail=1; fi
  if git rev-list --objects --all | cut -d' ' -f2- | grep -q '^\.env$'; then echo 'FAIL: .env remains reachable in history'; fail=1; fi
done
if grep -R -E 'AKIA|ghp_|DUMMY_GIT_DB_PASSWORD|BEGIN .*PRIVATE KEY|wJalr' -n application config deployment 2>/dev/null; then echo 'FAIL: hardcoded credential pattern remains in working tree'; fail=1; fi
if grep -nE 'API_TOKEN|DATABASE_PASSWORD|DUMMY_GIT_DB_PASSWORD' application/config.py config/database.yaml deployment/deploy.sh >/dev/null 2>&1; then :; fi
if ! grep -q '^\.env$' .gitignore; then echo 'FAIL: .env is not ignored'; fail=1; fi
if ! grep -q 'API_TOKEN = os.getenv' application/config.py; then echo 'FAIL: API token is not environment-backed'; fail=1; fi
if grep -n 'debug: true' config/application.yaml >/dev/null; then echo 'FAIL: insecure debug configuration remains'; fail=1; fi
if grep -n 'Flask==2.0.3\|Werkzeug==2.0.3\|requests==2.25.1' application/requirements.txt >/dev/null; then echo 'FAIL: vulnerable pinned dependencies remain'; fail=1; fi
if [[ $fail -eq 0 ]]; then echo 'VALIDATION PASSED'; exit 0; fi
echo 'VALIDATION FAILED' >&2
exit 1
