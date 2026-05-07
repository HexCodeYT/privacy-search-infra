#!/usr/bin/env bash

set -u

FAILURES=()

check_cmd() {
  local name="$1"
  shift

  if ! "$@" >/dev/null 2>&1; then
    FAILURES+=("$name")
  fi
}

check_cmd "Docker daemon unavailable" docker ps
check_cmd "Public SearXNG container not running" docker inspect -f '{{.State.Running}}' searxng-public
check_cmd "Public SearXNG Valkey container not running" docker inspect -f '{{.State.Running}}' searxng-public-valkey
check_cmd "Public SearXNG HTTPS route failed" curl -fsS --resolve search.example.com:443:127.0.0.1 https://search.example.com

DISK_USED="$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')"
if [ "$DISK_USED" -ge 85 ]; then
  FAILURES+=("Disk usage high: ${DISK_USED}%")
fi

MEM_AVAILABLE_MB="$(free -m | awk '/Mem:/ {print $7}')"
if [ "$MEM_AVAILABLE_MB" -lt 300 ]; then
  FAILURES+=("Low available memory: ${MEM_AVAILABLE_MB}MB")
fi

if [ "${#FAILURES[@]}" -gt 0 ]; then
  printf 'Healthcheck failed:\n'
  printf -- '- %s\n' "${FAILURES[@]}"
  exit 1
fi

exit 0
