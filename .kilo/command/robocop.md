---
description: Lance robocop check et corrige les erreurs (tout tests/ ou fichiers donnés)
---

# Robocop

Fichiers demandés : "$ARGUMENTS"

**Périmètre**
- Si des fichiers ou dossiers sont indiqués ci-dessus : exécute `robocop check` uniquement sur ceux-ci.
- Si c'est vide : exécute `robocop check tests/`.
- Si un chemin n'existe pas : signale-le et arrête-toi, sans te rabattre sur `tests/`.

Utilise la configuration de `pyproject.toml` (`language = ["fr"]`).

Choisis la première approche correcte, sans comparer d'alternatives.

- Si des erreurs sont trouvées : corrige uniquement les fichiers `.robot` et `.resource` du périmètre, en respectant les règles de l'AGENTS.md, puis relance `robocop check` sur ce même périmètre jusqu'à zéro erreur.
- Si une correction impose de modifier un fichier hors périmètre (ex. : renommer un keyword utilisé ailleurs) : ne la fais pas, signale-la.
- Ne modifie pas les dépendances, `pyproject.toml`, ni `.github/`.
- Rapporte à la fin : périmètre analysé, fichiers corrigés, erreurs restantes éventuelles.