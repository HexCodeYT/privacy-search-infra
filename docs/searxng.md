# SearXNG Deployment

## Overview

SearXNG is used as the public-facing metasearch engine for this stack.

The deployment separates the public search instance from private/internal services to avoid exposing personal or administrative infrastructure.

---

## Public Instance Design

The public SearXNG instance runs in a dedicated Docker stack with:

- Separate container name
- Dedicated bridge network
- Localhost-bound published port
- Reverse proxy access through Caddy
- Valkey-backed limiter support
- Public instance mode enabled
- Image proxy enabled

---

## Public and Private Separation

The private SearXNG instance remains separate from the public instance.

This avoids exposing the personal search environment and allows the public endpoint to use different controls, rate limits, and engine settings.

---

## Runtime Components

| Component | Purpose |
|---|---|
| searxng-public | Public SearXNG application container |
| searxng-public-valkey | Valkey backend for limiter/runtime state |
| Caddy | TLS termination and reverse proxy |
| Unbound | DNS resolver for container outbound requests |

---

## Important Settings

The public instance enables:

- `public_instance`
- `limiter`
- `image_proxy`
- `safe_search`
- Valkey backend configuration

Problematic or noisy engines can be disabled when they cause repeated upstream failures or excessive log noise.

Examples:

- ahmia
- torch
- wikidata

---

## Operational Notes

The service is monitored through container state checks and HTTPS route validation.

The public route is checked through the reverse proxy path rather than exposing the container directly.

---

## Security Notes

Secrets, real runtime keys, and environment-specific infrastructure details are excluded from this repository.

Example configuration files should be treated as templates, not production-ready secrets.

