# Firewall and Network Design

## Overview

The server uses a default-deny firewall policy with explicit allow rules for required services only.

iptables is used directly instead of higher-level wrappers to maintain full control over packet filtering and Docker interaction.

---

## Security Model

Default policy:

- INPUT: DROP
- FORWARD: controlled
- OUTPUT: allowed

Only explicitly required ports and interfaces are permitted.

---

## Exposed Services

| Service | Port | Access |
|---|---|---|
| SSH | 22/tcp | Public |
| WireGuard | 51820/udp | Public |
| HTTPS | 443/tcp | Public |
| HTTP | 80/tcp | Public (ACME challenge support) |

---

## Restricted Services

Several services are intentionally restricted to internal-only access.

Examples:

- Forgejo web UI
- SearXNG containers
- Internal DNS services
- Docker bridge traffic

---

## Docker Network Isolation

Custom Docker bridge networks are used to isolate services.

Examples:

- br-searxng
- br-sxpub

This allows interface-specific firewall filtering and service segmentation.

---

## Internal DNS Resolution

Unbound is configured as the local recursive DNS resolver.

It listens on:

- localhost
- WireGuard interface
- Docker bridge interfaces

Explicit iptables rules are required for Docker bridge DNS access.

---

## Reverse Proxy Routing

Caddy terminates HTTPS connections and proxies traffic internally to localhost-bound containers.

Examples:

- 127.0.0.1:8080
- 127.0.0.1:8081
- 127.0.0.1:3001

Containers themselves are not directly exposed publicly.

---

## ACME / TLS Notes

HTTP port 80 is temporarily required for ACME HTTP-01 validation during certificate issuance.

Blocking port 80 prevented Let's Encrypt validation and caused TLS issuance failures.

---

## Persistence

Firewall rules are persisted using:

```bash
iptables-save > /etc/iptables/rules.v4

This ensures rules survive server reboots.

Operational Philosophy

The infrastructure follows a minimal exposure model:

* expose only what is required
* isolate services internally
* separate public and private workloads
* prefer localhost binding where possible
* enforce segmentation between containers

