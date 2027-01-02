---
name: ecrire-pipeline-cicd
description: À utiliser pour écrire ou modifier un fichier YAML de pipeline CI/CD (`.github/workflows/*.yml`) pour le patrimoine de tests RealWorld, ainsi que les dépendances et tags associés.
---

# Écrire un pipeline CI/CD

Les règles de `AGENTS.md` s'appliquent en premier. Ce skill les complète.

## Validation humaine
- `AGENTS.md` prime. Toute création ou modification sous `.github/`, de dépendances, de versions, de `requirements.txt` ou de `pyproject.toml` exige une validation humaine explicite avant écriture.
- Présenter le plan (graphe de jobs, commandes, fichiers) et attendre sa validation.

## YAML et actions
- YAML valide, indentation 2 espaces, `shell: bash`, `timeout-minutes` sur chaque job, `concurrency` par référence pour annuler les runs obsolètes.
- Actions versionnées : `actions/checkout@v4`, `actions/setup-python@v5` (`cache: pip`), `actions/upload-artifact@v4`.
- Setup commun : checkout, Python, `python -m pip install -r requirements.txt`.

## Graphe de jobs (`needs`)
- Portes `smoke` avant la suite complète de **la même couche** uniquement : `tests-api` dépend de `smoke-api`, `tests-e2e` dépend de `smoke-e2e`.
- Ne jamais introduire de dépendance croisée entre les couches API et E2E si l'humain l'a interdite : ni `smoke-api` ↔ `smoke-e2e`, ni `tests-api` ↔ `tests-e2e`.
- `qualite` (formatage, lint, analyse, dryrun) sans `needs`.

## Sélection des tests Robot
- Plusieurs `--include` sont combinés en OU ; un ET s'écrit `apiANDsmoke` / `e2eANDsmoke` (User Guide RF §3.5.2).
- Smoke : `--include <couche>ANDsmoke` ; suite complète : `--include <couche>`.
- Toujours `--exclude regression-detectee`.
- `--outputdir` unique par couche, étape et shard pour éviter toute collision d'`output.xml`.

## Pabot et sharding
- Options Pabot **avant** les options Robot : `pabot --processes N --shard i/n <options Robot> tests/`.
- `--shard i/n` aligné sur la `matrix` GitHub ; `--processes` cohérent avec les vCPU du runner (`ubuntu-latest` → 2).
- Split au niveau suite par défaut ; `--testlevelsplit` envisageable sans risque de collision de session puisque les préparations, nettoyages et variables sont au niveau test (`AGENTS.md` §4).
- Ne jamais ajouter de dépendance Pabot sans validation humaine.

## E2E
- `rfbrowser init chromium` uniquement dans les jobs E2E, pas dans les jobs API ; Chromium headless par défaut.
- Jamais de `Sleep`, `waitForTimeout` ni contournement de timeout.

## Sécurité et artefacts
- Aucun secret en clair ni dans une URL ; ne pas logger de token.
- Ne jamais uploader `.auth/`, `.env` ni logs contenant un token ; `results/` uniquement, avec `retention-days` courte.
- Pas de `|| true` ni `continue-on-error` pour masquer un échec de test ; `if: always()` uniquement pour l'upload d'artefacts.
- Cibles fixées par `AGENTS.md` §2 ; aucun autre domaine en écriture.
- Exécution réelle autorisée uniquement en CI si l'humain l'a validée ; l'agent en local reste en `--dryrun`.

## Validation avant rendu
- `robocop format --check`, `robocop check`, `robotcode analyze code`, `robot --dryrun` (dont les sélections `apiANDsmoke` et `e2eANDsmoke`), et contrôle de syntaxe du YAML.
