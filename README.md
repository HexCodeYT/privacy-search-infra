# Public Search Stack

A production-oriented, privacy-focused metasearch deployment built with SearXNG, Caddy, Unbound DNS, Docker, and hardened Linux networking controls.

This project documents the architecture, deployment strategy, monitoring stack, and security considerations behind operating a publicly accessible self-hosted search platform.

---

## Core Components

- SearXNG
- Caddy reverse proxy
- Unbound recursive DNS
- Docker isolated bridge networking
- Valkey rate limiting backend
- iptables firewall controls
- Telegram health alerting
- HTTPS with automatic ACME certificate management

---

## Architecture Goals

- Privacy-first search access
- Minimal logging exposure
- Segregated public/private services
- Hardened network boundaries
- Lightweight infrastructure footprint
- Automated monitoring and recovery visibility

---

## Infrastructure Highlights

- Dedicated Docker bridge networks
- Reverse proxy TLS termination
- Public and private search instance separation
- DNS resolution through self-hosted Unbound
- Health monitoring with Telegram alerting
- Persistent firewall policy management
- Containerized deployment model

---

## Documentation

| Document | Description |
|---|---|
| docs/architecture.md | High-level infrastructure architecture |
| docs/searxng.md | SearXNG deployment and tuning |
| docs/caddy.md | Reverse proxy and TLS setup |
| docs/unbound.md | Recursive DNS integration |
| docs/firewall.md | iptables policy design |
| docs/monitoring.md | Healthcheck and alerting |
| docs/incident-response.md | Failure handling and operational recovery |

---

## Security Notes

Sensitive values, infrastructure identifiers, tokens, secrets, and internal topology details have been intentionally excluded or sanitized from this repository.

This repository is intended to document deployment patterns and operational concepts rather than provide a copy-paste production environment.

