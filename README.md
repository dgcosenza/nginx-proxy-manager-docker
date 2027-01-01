# Nginx Proxy Manager for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/nginx-proxy-manager-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/nginx-proxy-manager-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18140/badge)](https://www.bestpractices.dev/projects/18140)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fnginx-proxy-manager%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fnginx-proxy-manager%2Fsupply-chain.json)](https://github.com/dgcosenza/nginx-proxy-manager-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fnginx-proxy-manager%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/nginx-proxy-manager-docker?label=version&logo=github)](https://github.com/dgcosenza/nginx-proxy-manager-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/nginx-proxy-manager-docker?label=released&logo=github)](https://github.com/dgcosenza/nginx-proxy-manager-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/nginx-proxy-manager-docker?logo=github)](https://github.com/dgcosenza/nginx-proxy-manager-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/nginx-proxy-manager?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/nginx-proxy-manager)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/nginx-proxy-manager/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/nginx-proxy-manager)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker/pkgs/container/nginx-proxy-manager)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/nginx-proxy-manager-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/NginxProxyManager/nginx-proxy-manager/blob/develop/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/nginx-proxy-manager-docker?logo=github)](https://github.com/dgcosenza/nginx-proxy-manager-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Web & Reverse Proxy):** Graphical web UI for managing NGINX reverse proxy hosts, access lists, and automatic Let's Encrypt SSL/TLS certificates without editing config files manually.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Nginx Proxy Manager](https://nginxproxymanager.com/) combining Debian 13 NGINX, Node 24 LTS, and Certbot without legacy s6-overlay dependencies. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/nginx-proxy-manager`](https://hub.docker.com/r/dgcosenza/nginx-proxy-manager)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/nginx-proxy-manager`](https://github.com/dgcosenza/nginx-proxy-manager-docker/pkgs/container/nginx-proxy-manager) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/nginx-proxy-manager`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/nginx-proxy-manager-docker`](https://github.com/dgcosenza/nginx-proxy-manager-docker)
- **Upstream Application:** [`NginxProxyManager/nginx-proxy-manager`](https://nginxproxymanager.com/) (`MIT`)

---

## Overview

`dgcosenza/nginx-proxy-manager` builds official tagged releases of Nginx Proxy Manager from source on Debian 13 (`trixie-slim`) + Node 24 LTS for `linux/amd64` and `linux/arm64`:

- **Rootless by default:** Runs as `USER npm` (`1000:1000`) under `tini` listening on unprivileged ports `8080` (HTTP), `8443` (HTTPS), and `8181` (Admin UI) - map host ports `80:8080`, `443:8443`, `127.0.0.1:81:8181` with `--cap-drop ALL`.
- **Zero runtime package manager bloat:** `npm`, `yarn`, and `corepack` are removed after building the React frontend and backend production dependencies.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Nginx Proxy Manager | `2.17.1` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 135.5 MB, arm64: 135.6 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/nginx-proxy-manager@sha256:448719ecdc9ba480c43a5e70ecd8922e326259332ad575609383a8b5d173a44c` |
| GHCR mirror | `ghcr.io/dgcosenza/nginx-proxy-manager@sha256:448719ecdc9ba480c43a5e70ecd8922e326259332ad575609383a8b5d173a44c` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/nginx-proxy-manager@sha256:448719ecdc9ba480c43a5e70ecd8922e326259332ad575609383a8b5d173a44c` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (36 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-66471`, `CVE-2025-69720`, `CVE-2026-113351`, `CVE-2026-115506`, `CVE-2026-117610`, `CVE-2026-118370`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586` (+26 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/nginx-proxy-manager`), **GHCR** (`ghcr.io/dgcosenza/nginx-proxy-manager`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/nginx-proxy-manager`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/nginx-proxy-manager-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `2.17.1-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `2.17.1`) | Moving | Latest Debian 13 rebuild of that NPM release. |
| `2` | Moving | Latest verified NPM v2 build. |
| `latest` | Moving | Latest verified NPM build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/nginx-proxy-manager:2.17.1@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/nginx-proxy-manager:2.17.1@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/nginx-proxy-manager:2.17.1@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (`/api/` JSON + admin UI + HTTP fallback under `--cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (`/api/` JSON + admin UI + HTTP fallback under `--cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name nginx-proxy-manager \
  --restart unless-stopped \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:uid=1000,gid=1000,mode=1777,size=64m \
  -v npm_data:/data \
  -v npm_letsencrypt:/etc/letsencrypt \
  -p 80:8080 \
  -p 443:8443 \
  -p 127.0.0.1:81:8181 \
  dgcosenza/nginx-proxy-manager:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/nginx-proxy-manager-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8080/tcp` | HTTP proxy listener | Map host `80:8080` (override with `NPM_HTTP_PORT`) |
| `8443/tcp` | HTTPS proxy listener | Map host `443:8443` (override with `NPM_HTTPS_PORT`) |
| `8181/tcp` | Admin Web UI & `/api/` | Map host `127.0.0.1:81:8181` (override with `NPM_ADMIN_PORT`) |
| `/data` | Owner `npm:npm` (`1000:1000`) | SQLite database, NGINX host configs, access lists, and logs |
| `/etc/letsencrypt` | Owner `npm:npm` (`1000:1000`) | Let's Encrypt TLS certificates |

### Environment Variables

| Variable | Default | Description |
| --- | --- | --- |
| `NPM_HTTP_PORT` | `8080` | Container HTTP listener port |
| `NPM_HTTPS_PORT` | `8443` | Container HTTPS listener port |
| `NPM_ADMIN_PORT` | `8181` | Container Admin UI listener port |
| `DISABLE_IPV6` | `false` | Set `true` to disable IPv6 listeners |
| `DB_MYSQL_*` / `DB_POSTGRES_*` | *(SQLite default)* | Optional external MariaDB/PostgreSQL connection (`*__FILE` Docker Secrets supported) |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD ["sh", "-c", "curl -fsS -o /dev/null http://127.0.0.1:${NPM_ADMIN_PORT:-8181}/api/"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/nginx-proxy-manager-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/nginx-proxy-manager:latest

gh attestation verify oci://ghcr.io/dgcosenza/nginx-proxy-manager:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/nginx-proxy-manager-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/nginx-proxy-manager-docker.git
cd nginx-proxy-manager-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/nginx-proxy-manager:local \
  .

./tests/smoke.sh dgcosenza/nginx-proxy-manager:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/nginx-proxy-manager-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (Nginx Proxy Manager):** `MIT` - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/nginx-proxy-manager-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/NginxProxyManager/nginx-proxy-manager/blob/develop/LICENSE).
