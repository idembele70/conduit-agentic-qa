#!/usr/bin/env bash
set -euo pipefail

export COMPOSE_PROJECT_NAME="${COMPOSE_PROJECT_NAME:-docker}"
COMPOSE=(docker compose --env-file .env -f docker/compose.yml)

if [ ! -f .env ]; then
    db_password="$(openssl rand -hex 32)"
    jwt_secret="$(openssl rand -hex 32)"
    umask 077
    printf 'DB_PASSWORD=%s\nJWT_SECRET=%s\n' "$db_password" "$jwt_secret" > .env
fi

if [ -z "$("${COMPOSE[@]}" ps -q)" ]; then
    "${COMPOSE[@]}" up -d --wait
fi

curl --fail --silent --show-error \
    --retry 30 --retry-connrefused --retry-delay 1 --retry-all-errors \
    http://localhost:3210/api/tags > /dev/null
