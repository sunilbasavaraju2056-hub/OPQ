#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
name="hackathon-app-validation"
cleanup(){ docker rm -f "$name" >/dev/null 2>&1 || true; }
trap cleanup EXIT
docker build -t hackathon-app:validation .
docker run -d --name "$name" -p 5056:5000 hackathon-app:validation >/dev/null
for i in {1..30}; do curl -fsS http://127.0.0.1:5056/health >/dev/null && break; sleep 0.25; done
curl -fsS http://127.0.0.1:5056/health | grep -q 'healthy'
ports=$(docker inspect -f '{{range $p,$v := .NetworkSettings.Ports}}{{$p}} {{end}}' "$name")
[[ "$ports" == *"5000/tcp"* ]] || { echo 'FAIL: correct port is not exposed'; exit 1; }
echo 'PASS: Docker image, container, port, and health endpoint'
cleanup
trap - EXIT
