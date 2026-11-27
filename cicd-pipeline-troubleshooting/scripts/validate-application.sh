#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export APP_ENV="test"
python3 -m pytest -q tests
for endpoint in / /health /api/info /api/products; do
  python3 - <<PY >/tmp/cicd-app-check.log 2>&1 &
import os, sys
sys.path.insert(0, 'application')
from app import app
app.run(host='127.0.0.1', port=5055)
PY
  server_pid=$!
  trap 'kill $server_pid 2>/dev/null || true' EXIT
  for i in {1..20}; do curl -fsS "http://127.0.0.1:5055$endpoint" >/dev/null && break; sleep 0.2; done
  curl -fsS "http://127.0.0.1:5055$endpoint" >/dev/null || { echo "FAIL: $endpoint"; kill $server_pid; exit 1; }
  kill $server_pid 2>/dev/null || true
  wait $server_pid 2>/dev/null || true
  trap - EXIT
  echo "PASS: $endpoint"
done
