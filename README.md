# Public Privacy-First Search Infrastructure

Production-style self-hosted infrastructure stack focused on:

- privacy-first search
- network isolation
- reverse proxy security
- DNS control
- monitoring and alerting
- containerized deployment
- infrastructure documentation

---

## Stack Overview

Core technologies:

- SearXNG
- Caddy
- Docker
- Valkey
- Unbound DNS
- WireGuard
- iptables
- Telegram alerting

---

## Features

### Public SearXNG Instance

Self-hosted metasearch engine with:

- privacy-focused architecture
- no third-party analytics
- isolated Docker networking
- internal DNS routing
- rate limiting
- HTTPS reverse proxying

---

### Network Segmentation

Custom Docker bridge networks are used to isolate workloads.

Examples:

- br-searxng
- br-sxpub

Services are bound internally where possible and exposed only through Caddy.

---

### DNS Infrastructure

Unbound operates as the recursive resolver for:

- localhost
- WireGuard clients
- Docker bridge networks

This allows controlled internal DNS resolution without relying directly on external resolvers.

---

### Monitoring

Healthcheck scripts validate:

- container availability
- HTTPS routing
- Docker health
- memory availability
- disk usage

Telegram alerting is used for operational notifications.

---

## Infrastructure Components

| Component | Purpose |
|---|---|
| SearXNG | Privacy-focused search |
| Caddy | Reverse proxy + TLS |
| Valkey | Rate limiter backend |
| Unbound | Recursive DNS |
| WireGuard | Secure remote administration |
| iptables | Firewall enforcement |

---

## Repository Structure

```text
compose/      -> container stacks
docs/         -> infrastructure documentation
scripts/      -> operational tooling
screenshots/  -> deployment screenshots
```

---

## Security Notes

This repository contains sanitized infrastructure examples only.

Secrets, production credentials, certificates, and sensitive internal data are excluded.

---

## Documentation

- architecture.md
- firewall.md
- monitoring.md
- searxng.md
- unbound.md
- caddy.md
- incident-response.md

---

## Architecture

See:

```
docs/architecture-diagram.txt
```
