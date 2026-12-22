# syntax=docker/dockerfile:1.7

ARG NODE_BASE=node:24.24.0-trixie-slim@sha256:dba4ec110a0d6a2f5c030319586a231e634325e344b80577e25f9cbf303aa6f7
ARG NPM_VERSION=2.17.1

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/nginx-proxy-manager-docker"

# ---- Stage 1: fetch upstream source & build frontend + backend -------------
FROM ${NODE_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG NPM_VERSION
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /src

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        git \
        python3; \
    rm -rf /var/lib/apt/lists/*; \
    git clone --depth 1 --branch "v${NPM_VERSION}" https://github.com/NginxProxyManager/nginx-proxy-manager.git /src; \
    yarn --cwd /src/frontend install --frozen-lockfile; \
    yarn --cwd /src/frontend locale-compile; \
    yarn --cwd /src/frontend build; \
    node -e 'const fs=require("fs"); const p=JSON.parse(fs.readFileSync("/src/backend/package.json","utf8")); p.dependencies={...(p.dependencies||{}), "mysql2":"^3.25.0"}; p.resolutions={...(p.resolutions||{}), "basic-ftp":"^6.2.4", "minimatch":"^11.0.8", "mysql2":"^3.25.0", "tar":"^8.1.0"}; fs.writeFileSync("/src/backend/package.json", JSON.stringify(p,null,2)+"\n");'; \
    yarn --cwd /src/backend install --production; \
    yarn cache clean; \
    install -d /out/app /out/rootfs /out/notices; \
    cp -a /src/backend/. /out/app/; \
    cp -a /src/frontend/dist /out/app/frontend; \
    cp -a /src/docker/rootfs/etc/nginx /out/rootfs/nginx; \
    cp -a /src/docker/rootfs/var/www /out/rootfs/www; \
    rm -f /out/rootfs/nginx/conf.d/dev.conf; \
    node -e 'const fs=require("fs"), p=require("path"); function strip(o){if(Array.isArray(o))return o.forEach(strip); if(o&&typeof o==="object"){delete o.examples; delete o.example; Object.values(o).forEach(strip);}} function walk(d){for(const e of fs.readdirSync(d,{withFileTypes:true})){const f=p.join(d,e.name); if(e.isDirectory())walk(f); else if(f.endsWith(".json")){const j=JSON.parse(fs.readFileSync(f,"utf8")); strip(j); fs.writeFileSync(f,JSON.stringify(j));}}} walk("/out/app/schema");'; \
    install -m 0644 /src/LICENSE /out/notices/LICENSE

# ---- Stage 2: hardened, rootless Debian 13 + Node 24 + NGINX + Certbot -----
FROM ${NODE_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        apache2-utils \
        ca-certificates \
        certbot \
        curl \
        jq \
        libnginx-mod-stream \
        nginx \
        openssl \
        tini \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* \
        /usr/local/lib/node_modules/npm \
        /usr/local/lib/node_modules/corepack \
        /usr/local/bin/npm \
        /usr/local/bin/npx \
        /usr/local/bin/corepack \
        /opt/yarn* \
        /usr/local/bin/yarn \
        /usr/local/bin/yarnpkg \
        /etc/nginx/sites-enabled/* \
        /etc/nginx/conf.d/*; \
    if id -u node >/dev/null 2>&1; then userdel -r node || true; fi; \
    groupadd --gid 1000 npm; \
    useradd --uid 1000 --gid 1000 --home-dir /data --no-create-home --shell /usr/sbin/nologin npm; \
    ln -sfn /etc/nginx/modules-enabled /etc/nginx/modules; \
    install -d -o npm -g npm -m 0750 \
        /data /etc/letsencrypt /run/nginx /tmp/nginx /tmp/nginx/body \
        /var/log/nginx /var/lib/nginx /var/lib/nginx/cache/public \
        /var/lib/nginx/cache/private /var/cache/nginx/proxy_temp

COPY --from=builder --chown=npm:npm /out/app/ /app/
COPY --from=builder /out/rootfs/nginx/ /etc/nginx/
COPY --from=builder /out/rootfs/www/ /var/www/
COPY --from=builder /out/notices/ /usr/share/doc/nginx-proxy-manager-notices/
COPY --chmod=0755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN set -eux; \
    sed -ri 's/^user[[:space:]]+npm;/# user npm;/' /etc/nginx/nginx.conf; \
    chown -R npm:npm /etc/nginx/conf.d /var/www; \
    node --version; \
    nginx -v; \
    certbot --version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG NPM_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    NODE_ENV=production \
    TZ=Etc/UTC \
    NPM_BUILD_VERSION=${NPM_VERSION} \
    NPM_HTTP_PORT=8080 \
    NPM_HTTPS_PORT=8443 \
    NPM_ADMIN_PORT=8181

WORKDIR /app
VOLUME ["/data", "/etc/letsencrypt"]
EXPOSE 8080/tcp 8443/tcp 8181/tcp

USER npm

HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD ["sh", "-c", "curl -fsS -o /dev/null http://127.0.0.1:${NPM_ADMIN_PORT:-8181}/api/"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]

LABEL org.opencontainers.image.title="Nginx Proxy Manager (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Nginx Proxy Manager compiled from official source on Debian 13 (trixie-slim) with Node 24 LTS, NGINX, and Certbot, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/nginx-proxy-manager" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${NPM_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="node:24-trixie-slim" \
      io.github.dgcosenza.nginx_proxy_manager.upstream_version="${NPM_VERSION}"
