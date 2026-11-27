#!/usr/bin/env bash
set -euo pipefail
docker rm -f hackathon-app >/dev/null 2>&1 || true
docker rm -f hackathon-app-validation >/dev/null 2>&1 || true
docker rmi -f hackathon-app:latest hackathon-app:validation >/dev/null 2>&1 || true
rm -rf artifact
echo "Challenge-specific containers, image tags, and artifact directory removed."
