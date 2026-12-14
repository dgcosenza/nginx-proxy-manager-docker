#!/usr/bin/env bash
# Smoke test for dgcosenza/nginx-proxy-manager.
# Verifies rootless + cap_drop ALL execution (uid 1000) on unprivileged ports,
# /api/ healthcheck returning JSON status OK, admin frontend HTML, and default HTTP host.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/nginx-proxy-manager:latest}}"
NAME="${NAME:-npm-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Hardened rootless run (uid 1000, cap_drop ALL)"
docker run -d --name "$NAME" \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /data:uid=1000,gid=1000,mode=0750 \
  --tmpfs /etc/letsencrypt:uid=1000,gid=1000,mode=0750 \
  --tmpfs /tmp:uid=1000,gid=1000,mode=1777,size=64m \
  -e DISABLE_IPV6=true \
  "$IMAGE"

for _ in $(seq 1 45); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" != "healthy" ]; then
  docker logs "$NAME"
  exit 1
fi
test "$(docker exec "$NAME" id -u)" = "1000"

echo "== 2. Verify /api/ status JSON and admin UI"
API_JSON="$(docker exec "$NAME" curl -fsS http://127.0.0.1:8181/api/)"
echo "API response: ${API_JSON}"
grep -q '"status":"OK"' <<< "$API_JSON"
docker exec "$NAME" curl -fsS -o /dev/null http://127.0.0.1:8181/
docker exec "$NAME" curl -fsS -o /dev/null http://127.0.0.1:8080/
echo "Smoke test passed."
