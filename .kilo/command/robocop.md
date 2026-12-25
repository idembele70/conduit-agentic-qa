# Robocop

Exécute `robocop check` sur le dépôt (`tests/`), en utilisant la configuration de `pyproject.toml` (`language = ["fr"]`).

Choisis la première approche correcte, sans comparer d'alternatives.

- Si des erreurs sont trouvées : corrige uniquement les fichiers `.robot` et `.resource` concernés, en respectant les règles de l'AGENTS.md, puis relance `robocop check` jusqu'à zéro erreur.
- Ne modifie pas les dépendances, `pyproject.toml`, ni `.github/`.
- Rapporte à la fin : fichiers corrigés, erreurs restantes éventuelles.