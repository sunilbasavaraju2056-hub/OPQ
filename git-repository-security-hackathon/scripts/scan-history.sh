#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p reports
if command -v gitleaks >/dev/null 2>&1; then gitleaks git --report-format json --report-path reports/gitleaks-history.json . || true; fi
if command -v trufflehog >/dev/null 2>&1; then trufflehog git file://"$(pwd)" --json > reports/trufflehog-history.json 2>/dev/null || true; fi
