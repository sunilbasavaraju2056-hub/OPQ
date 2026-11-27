#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
IMAGE="${IMAGE:-container-security-hackathon:initial}"
fail=0

printf 'Initial assessment for %s\n' "$IMAGE"
printf 'Image user: '; docker inspect -f '{{.Config.User}}' "$IMAGE"
printf 'Exposed ports: '; docker inspect -f '{{range $p,$v := .Config.ExposedPorts}}{{$p}} {{end}}' "$IMAGE"
printf 'Healthcheck: '; docker inspect -f '{{json .Config.Healthcheck}}' "$IMAGE"
if docker inspect -f '{{.Config.User}}' "$IMAGE" | grep -Eq '^$|^0$|^root$'; then echo 'Finding: image may run as root'; fail=1; fi
if grep -R -n 'DUMMY-CONTAINER-TOKEN-7d8f9a' Dockerfile application docker-compose.yml >/dev/null; then echo 'Finding: seeded dummy secret is present'; fail=1; fi
if grep -nE 'privileged:[[:space:]]*true|2222:22|netcat|openssh|curl' docker-compose.yml Dockerfile >/dev/null; then echo 'Finding: risky runtime or unnecessary packages/ports detected'; fail=1; fi
exit "$fail"
