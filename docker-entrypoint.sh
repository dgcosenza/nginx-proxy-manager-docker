#!/usr/bin/env bash
# Hardened rootless entrypoint for dgcosenza/nginx-proxy-manager.
# Prepares runtime directories, generates ephemeral NPM_PEER_SECRET and dynamic
# DNS resolver config, supervises backend (Node) and NGINX cleanly under tini.
set -Eeuo pipefail

NPM_HTTP_PORT="${NPM_HTTP_PORT:-8080}"
NPM_HTTPS_PORT="${NPM_HTTPS_PORT:-8443}"
NPM_ADMIN_PORT="${NPM_ADMIN_PORT:-8181}"

# Ensure required runtime directories exist
mkdir -p \
  /data/nginx/default_host \
  /data/nginx/default_www \
  /data/nginx/proxy_host \
  /data/nginx/redirection_host \
  /data/nginx/stream \
  /data/nginx/dead_host \
  /data/nginx/temp \
  /data/custom_ssl \
  /data/logs \
  /data/access \
  /data/letsencrypt-acme-challenge \
  /etc/letsencrypt \
  /run/nginx \
  /tmp/nginx/body \
  /var/log/nginx \
  /var/lib/nginx/cache/public \
  /var/lib/nginx/cache/private \
  /var/cache/nginx/proxy_temp

rm -f /run/nginx/nginx.pid
touch /var/log/nginx/error.log 2>/dev/null || true

# Resolve Docker Secrets (*__FILE)
while IFS='=' read -r k v; do
  if [[ "$k" == *__FILE ]] && [ -f "$v" ]; then
    target="${k%__FILE}"
    export "$target"="$(< "$v")"
  fi
done < <(env)

# Generate dynamic DNS resolver include for NGINX
RESOLVERS="$(awk 'BEGIN{ORS=" "} $1=="nameserver" { sub(/%.*$/,"",$2); print ($2 ~ ":")? "["$2"]": $2 }' /etc/resolv.conf)"
if [ -n "${RESOLVERS// /}" ]; then
  if [ "${DISABLE_IPV6:-false}" = "true" ]; then
    printf 'resolver %s ipv6=off valid=10s;\n' "${RESOLVERS% }" > /etc/nginx/conf.d/include/resolvers.conf
  else
    printf 'resolver %s valid=10s;\n' "${RESOLVERS% }" > /etc/nginx/conf.d/include/resolvers.conf
  fi
fi

# Generate fresh peer authentication secret between NGINX admin vhost and Node backend
NPM_PEER_SECRET="$(head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n')"
export NPM_PEER_SECRET

# Render production.conf from upstream template
if [ -f /etc/nginx/conf.d/production.conf.template ]; then
  sed -E \
    -e "s/\{\{NPM_ADMIN_PORT\}\}/${NPM_ADMIN_PORT}/g" \
    -e "s/\{\{NPM_PEER_SECRET\}\}/${NPM_PEER_SECRET}/g" \
    /etc/nginx/conf.d/production.conf.template > /etc/nginx/conf.d/production.conf
fi

# Patch default.conf ports for rootless operation when non-80/443 ports are configured
if [ -f /etc/nginx/conf.d/default.conf ]; then
  sed -Ei \
    -e "s/listen[[:space:]]+80;/listen ${NPM_HTTP_PORT};/g" \
    -e "s/listen[[:space:]]+\[::\]:80;/listen [::]:${NPM_HTTP_PORT};/g" \
    -e "s/listen[[:space:]]+443[[:space:]]+ssl;/listen ${NPM_HTTPS_PORT} ssl;/g" \
    -e "s/listen[[:space:]]+\[::\]:443[[:space:]]+ssl;/listen [::]:${NPM_HTTPS_PORT} ssl;/g" \
    /etc/nginx/conf.d/default.conf
fi

# Optionally disable IPv6 listeners
if [ "${DISABLE_IPV6:-false}" = "true" ]; then
  sed -Ei 's/^[[:space:]]*listen[[:space:]]+\[::\].*/# &/' /etc/nginx/conf.d/*.conf
fi

CERTBOT_VERSION="$(certbot --version 2>/dev/null | awk '{print $2}' || echo 'unknown')"
export CERTBOT_VERSION
export HOME="/data"

# Validate NGINX syntax before launching
/usr/sbin/nginx -t

# Start Node backend and NGINX cleanly; propagate termination signals
cd /app
node --abort_on_uncaught_exception --max_old_space_size=250 index.js &
BACKEND_PID=$!

/usr/sbin/nginx &
NGINX_PID=$!

cleanup() {
  kill -TERM "$NGINX_PID" "$BACKEND_PID" 2>/dev/null || true
  wait "$NGINX_PID" "$BACKEND_PID" 2>/dev/null || true
}
trap cleanup TERM INT EXIT

wait -n "$BACKEND_PID" "$NGINX_PID"
exit $?
