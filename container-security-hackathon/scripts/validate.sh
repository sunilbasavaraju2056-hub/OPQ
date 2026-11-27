#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
IMAGE="${IMAGE:-container-security-hackathon:secure}"
fail=0

echo "[1/6] Checking application endpoints"
container=$(docker run -d --rm -p 18080:8080 --read-only --tmpfs /tmp "$IMAGE")
cleanup() { docker rm -f "$container" >/dev/null 2>&1 || true; }
trap cleanup EXIT
for i in {1..20}; do
  if curl -fsS http://127.0.0.1:18080/health >/dev/null; then break; fi
  sleep 0.25
done
curl -fsS http://127.0.0.1:18080/health | grep -q 'healthy' || fail=1
curl -fsS http://127.0.0.1:18080/info >/dev/null || fail=1
curl -fsS http://127.0.0.1:18080/api/orders >/dev/null || fail=1

echo "[2/6] Checking non-root runtime"
uid=$(docker inspect -f '{{.Config.User}}' "$IMAGE")
[[ -n "$uid" && "$uid" != "0" && "$uid" != "root" ]] || { echo "FAIL: image runs as root or unspecified"; fail=1; }

echo "[3/6] Checking exposed ports"
ports=$(docker inspect -f '{{range $p,$v := .Config.ExposedPorts}}{{$p}} {{end}}' "$IMAGE")
[[ "$ports" == *"8080/tcp"* ]] || fail=1
[[ "$ports" != *"22/tcp"* ]] || { echo "FAIL: SSH port exposed"; fail=1; }

echo "[4/6] Checking healthcheck and metadata"
docker inspect -f '{{.Config.Healthcheck.Test}}' "$IMAGE" | grep -q 'curl' || fail=1
docker inspect -f '{{.Config.Labels}}' "$IMAGE" | grep -Eq 'org.opencontainers.image.(title|source|version|authors)' || fail=1

echo "[5/6] Checking insecure seeded values"
! grep -R -E 'DUMMY-CONTAINER-TOKEN-7d8f9a|DUMMY-CONTAINER-' -n Dockerfile application docker-compose.yml || fail=1
! docker run --rm --entrypoint sh "$IMAGE" -c 'env | grep -E "DUMMY_API_TOKEN|DUMMY-CONTAINER"' >/dev/null 2>&1 || fail=1

echo "[6/6] Checking compose restrictions"
if grep -Eq 'privileged:[[:space:]]*true|2222:22|--read-only|readonly:' docker-compose.yml 2>/dev/null; then :; fi
! grep -Eq 'privileged:[[:space:]]*true|2222:22' docker-compose.yml || fail=1

cleanup
trap - EXIT
if [[ $fail -eq 0 ]]; then echo "VALIDATION PASSED"; exit 0; fi
echo "VALIDATION FAILED" >&2
exit 1
