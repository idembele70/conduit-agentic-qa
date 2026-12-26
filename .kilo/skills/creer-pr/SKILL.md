---
name: creer-pr
description: Crée une branche, un commit et une PR (ou MR) GitHub à partir du git diff. À utiliser quand l'utilisateur demande de créer une branche, une PR ou une MR pour une tâche.
---

# Créer une PR

1. Lis `git status`, `git diff` et `git diff --staged`. S'il n'y a aucun changement, arrête-toi.
2. Si des fichiers semblent sans rapport avec la tâche ou contiennent des secrets, exclus-les et signale-les.
3. Depuis la branche courante, crée `<type>/<description-courte>` (feat, fix, test, chore...). Si tu es déjà sur une branche de travail, demande avant d'en créer une autre.
4. Ajoute les fichiers concernés un par un (jamais `git add .`), committe, puis pousse la branche.
5. Liste les labels avec `gh label list` et choisis le plus adapté. N'en crée jamais.
6. Crée la PR avec `gh pr create --assignee "@me" --label "<label>"`, un titre clair et une description basée uniquement sur le diff.
7. Donne le lien de la PR, le label choisi et les fichiers exclus.

Ne merge jamais, ne force jamais un push et ne pousse jamais sur la branche principale.