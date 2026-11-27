#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p reports
if command -v gitleaks >/dev/null 2>&1; then gitleaks detect --source . --no-git --report-format json --report-path reports/gitleaks-current.json || true; fi
if command -v trufflehog >/dev/null 2>&1; then trufflehog filesystem . --json > reports/trufflehog-current.json 2>/dev/null || true; fi
if command -v pip-audit >/dev/null 2>&1; then pip-audit -r application/requirements.txt --format json --output reports/pip-audit.json || true; fi
if command -v semgrep >/dev/null 2>&1; then semgrep ci --config=p/ci --json --output reports/semgrep.json || true; fi
