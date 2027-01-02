#!/usr/bin/env bash
set -euo pipefail

dossier="${1:?Dossier de résultats requis}"

if [ ! -d "$dossier" ]; then
    exit 0
fi

while IFS= read -r -d '' fichier; do
    sed -E -i \
        -e 's/("password"[[:space:]]*:[[:space:]]*")[^"]*(")/\1[REDACTED]\2/g' \
        -e 's/("token"[[:space:]]*:[[:space:]]*")[^"]*(")/\1[REDACTED]\2/g' \
        -e 's/(Authorization[=: ]+Token[[:space:]]+)[A-Za-z0-9._-]+/\1[REDACTED]/g' \
        "$fichier"
done < <(find "$dossier" -name output.xml -type f -print0)

find "$dossier" \( -name log.html -o -name report.html \) -type f -delete
