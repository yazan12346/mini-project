#!/bin/bash
# Reset the local sandbox environment. Safe to run multiple times.
set -euo pipefail

echo "[reset] Bringing down compose stack (containers and anonymous volumes)"
docker compose down --volumes --remove-orphans || true

echo "[reset] Removing named volumes used by the sandbox (if present)"
docker volume rm sandbox-main_logs || true
docker volume rm sandbox-main_browser-profile || true
docker volume rm logs || true

echo "[reset] Recreating internal sandbox network"
docker network rm sandbox-net || true
docker network create --driver bridge --internal --subnet 172.28.0.0/16 sandbox-net || true

echo "[reset] Done."
