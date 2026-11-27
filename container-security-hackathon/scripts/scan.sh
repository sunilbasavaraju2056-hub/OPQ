#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
IMAGE="${IMAGE:-container-security-hackathon:initial}"
REPORT="${REPORT:-reports/trivy-initial.json}"
mkdir -p reports
if command -v trivy >/dev/null 2>&1; then
  trivy image --severity UNKNOWN,LOW,MEDIUM,HIGH,CRITICAL --format json --output "$REPORT" "$IMAGE"
  trivy image --severity HIGH,CRITICAL --format table "$IMAGE"
elif command -v grype >/dev/null 2>&1; then
  grype "$IMAGE" -o json > "$REPORT"
  grype "$IMAGE" -o table
else
  echo "Install Trivy or Grype before scanning." >&2
  exit 127
fi
