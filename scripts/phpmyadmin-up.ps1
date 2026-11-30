# Levanta phpMyAdmin (y MySQL si hace falta) e imprime la URL en consola.
$ErrorActionPreference = "Stop"
$projectRoot = Split-Path -Parent $PSScriptRoot
Push-Location $projectRoot
try {
    docker compose up -d phpmyadmin
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    Write-Host ""
    Write-Host "========== phpMyAdmin =========="
    Write-Host "Interfaz:    http://localhost:8081"
    Write-Host "Base de datos: pasteleria"
    Write-Host "Usuario:     root"
    Write-Host "Contraseña:  (DB_PASSWORD o root por defecto)"
    Write-Host "================================="
    Write-Host ""
} finally {
    Pop-Location
}