#!/usr/bin/env bash
set -euo pipefail

if [ ! -f .env ]; then
    echo ".env absent : générer le fichier via .kilo/setup-script avant de démarrer la stack." >&2
    exit 1
fi

export COMPOSE_PROJECT_NAME="${COMPOSE_PROJECT_NAME:-docker}"
COMPOSE=(docker compose --env-file .env -f docker/compose.yml)

if [ -z "$("${COMPOSE[@]}" ps -q)" ]; then
    "${COMPOSE[@]}" up -d --wait
fi

curl --fail --silent --show-error \
    --retry 30 --retry-connrefused --retry-delay 1 --retry-all-errors \
    http://localhost:3210/api/tags > /dev/null
