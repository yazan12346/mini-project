docker network inspect sandbox-net >/dev/null 2>&1 || docker network create --driver bridge --internal --subnet 172.28.0.0/16 sandbox-net
docker compose up --build
#!/bin/bash
# Simple wrapper to run the sandbox and attempt a tidy reset on exit.
set -euo pipefail

cleanup() {
  echo "[run_sandbox] Shutting down sandbox and running reset script..."
  ./scripts/reset.sh || true
}

trap cleanup EXIT INT TERM

# ensure we run from the repo root
cd "$(dirname "$0")"/.. || true

# Ensure network exists (idempotent)
docker network inspect sandbox-net >/dev/null 2>&1 || \
  docker network create --driver bridge --internal --subnet 172.28.0.0/16 sandbox-net

echo "[run_sandbox] Starting compose (press Ctrl-C to stop)"
docker compose up --build
