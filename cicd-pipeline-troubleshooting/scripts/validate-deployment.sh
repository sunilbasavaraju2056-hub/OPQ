#!/usr/bin/env bash
set -euo pipefail
if ! curl -fsS http://127.0.0.1:5000/health >/dev/null; then echo 'FAIL: deployed application is not healthy on port 5000'; exit 1; fi
echo 'PASS: deployment health check at http://127.0.0.1:5000/health'
