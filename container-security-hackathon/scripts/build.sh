#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
IMAGE="${IMAGE:-container-security-hackathon:initial}"
DOCKER_BUILDKIT=1 docker build --pull -t "$IMAGE" .
