#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")/.."
docker compose up -d phpmyadmin

printf '\n========== phpMyAdmin ==========\n'
printf 'Interfaz:      http://localhost:8081\n'
printf 'Base de datos: pasteleria\n'
printf 'Usuario:       root\n'
printf 'Contraseña:    (DB_PASSWORD o root por defecto)\n'
printf '=================================\n\n'