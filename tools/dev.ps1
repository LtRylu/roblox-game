# Convenience script: lint + format + start Rojo sync server.

param([switch]$NoServe)

$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot -Parent)

Write-Host ">>> selene"
selene src/

Write-Host ">>> stylua"
stylua --check src/

if (-not $NoServe) {
    Write-Host ">>> rojo serve (port 34872) — open the Rojo plugin in Studio and Connect"
    rojo serve default.project.json
}
