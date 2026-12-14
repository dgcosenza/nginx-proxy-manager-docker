# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade` and the latest verified upstream Nginx Proxy Manager release.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/nginx-proxy-manager-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, entrypoint, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in Nginx Proxy Manager itself should also be reported upstream via <https://github.com/NginxProxyManager/nginx-proxy-manager/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `npm` (`1000:1000`) by default on unprivileged ports (`8080/8443/8181`), configurable to `80/443/81` with `NET_BIND_SERVICE`.

## Hardening recommendations

* Pin production deployments by `@sha256:<digest>`.
* Keep admin UI port (`8181`/`81`) restricted to localhost or an internal management network.
* Change the initial administrator credentials immediately after first boot.
* Run with `cap_drop: [ALL]` (add `NET_BIND_SERVICE` only when binding ports < 1024) and `security_opt: [no-new-privileges:true]`.
