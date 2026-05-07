# Architecture Overview

## High-Level Design

The stack is designed around a segmented, security-focused deployment model for operating a publicly accessible privacy-oriented metasearch platform.

The infrastructure separates public-facing services, internal administration services, recursive DNS resolution, and monitoring components into isolated layers.

Core objectives:

- Minimize unnecessary public exposure
- Maintain operational observability
- Isolate service boundaries
- Reduce external dependency footprint
- Preserve deployment simplicity
- Support reproducible infrastructure management

---

## Core Stack Components

| Component | Purpose |
|---|---|
| SearXNG | Metasearch engine aggregation |
| Caddy | Reverse proxy and automatic TLS |
| Unbound | Recursive DNS resolver |
| Valkey | Limiter and temporary runtime storage |
| Docker | Service isolation and orchestration |
| iptables | Network traffic enforcement |
| Telegram Alerts | Infrastructure monitoring notifications |

---

## Network Segmentation

The deployment uses isolated Docker bridge networks to separate service groups and reduce unnecessary cross-container exposure.

### Public Search Network

- Dedicated Docker bridge
- Public-facing SearXNG instance
- Separate Valkey backend
- Restricted DNS access controls
- Reverse proxied through Caddy

### Private Service Network

Internal services remain separated from public infrastructure paths.

Examples include:

- Private search services
- Administrative tooling
- Git infrastructure
- VPN-only services

---

## Traffic Flow

### Public Search Requests

Client Request
→ Caddy Reverse Proxy
→ Public SearXNG Instance
→ External Search Engines

TLS termination occurs at the reverse proxy layer using automatic ACME certificate management.

---

## DNS Resolution Strategy

The deployment uses self-hosted Unbound recursive DNS resolution instead of relying exclusively on third-party public resolvers.

Advantages include:

- Reduced external DNS dependency
- Local recursive caching
- Greater visibility into resolver behavior
- Fine-grained access control by interface/subnet

Docker bridge interfaces are explicitly authorized through Unbound access-control policies and iptables rules.

---

## Firewall Design

iptables is used with a default-drop inbound policy.

Only explicitly required services are exposed.

Examples include:

- HTTPS (443)
- HTTP (80) for ACME validation
- WireGuard VPN
- Restricted SSH access

Internal DNS access is limited to approved interfaces and container bridge networks.

---

## Monitoring and Alerting

A lightweight Bash-based health monitoring system performs service validation checks against:

- Docker daemon availability
- Container runtime state
- Local HTTP availability
- HTTPS reverse proxy validation
- WireGuard availability
- Disk usage thresholds
- Memory availability
- Backup freshness

Failures trigger Telegram alert notifications.

---

## Operational Philosophy

The stack prioritizes:

- Simplicity over unnecessary complexity
- Explicit network boundaries
- Observable infrastructure behavior
- Minimal trusted surface area
- Lightweight operational overhead

The deployment intentionally avoids excessive orchestration complexity while still maintaining production-oriented operational controls.

