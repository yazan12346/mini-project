<#
  run_sandbox.ps1
  Lightweight wrapper to start the sandbox and call reset on exit.
  Edit or run directly from the repo root.
#>

$ErrorActionPreference = 'Stop'

function Cleanup {
    Write-Host "[run_sandbox] Shutting down sandbox and running reset script..."
    & .\scripts\reset.sh
}

Register-EngineEvent PowerShell.Exiting -Action { Cleanup }

Push-Location -LiteralPath (Split-Path -Path $MyInvocation.MyCommand.Path -Parent)\.. | Out-Null

# Ensure network exists
$net = docker network ls --filter name=sandbox-net --format "{{.Name}}"
if (-not $net) {
    docker network create --driver bridge --internal --subnet 172.28.0.0/16 sandbox-net | Out-Null
}

Write-Host "[run_sandbox] Starting docker compose (Ctrl-C to stop)"
docker compose up --build

Cleanup
Pop-Location | Out-Null
