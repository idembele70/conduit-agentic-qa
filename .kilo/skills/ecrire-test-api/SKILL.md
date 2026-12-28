---
name: ecrire-test-api
description: À utiliser pour écrire ou modifier un test d'API RealWorld avec Robot Framework, RequestsLibrary et JSONLibrary dans tests/fonctionnalites/*/specifications/api/, ainsi que les mots-clés API et les schémas JSON associés.
---

# Écrire un test API (RequestsLibrary)

Les règles de `AGENTS.md` s'appliquent en premier. Ce skill les complète.

## Session et authentification
- `Create Session` dans `Suite Setup`, base : `https://api.realworld.show/api`.
- Header d'authentification défini par la spec : `Authorization: Token <jwt>`.
- Token obtenu via `POST /api/users/login` dans le setup, stocké dans un fichier temporaire sous `.auth/`. Jamais affiché ni loggé en clair.
- Les appels passent par `GET On Session`, `POST On Session`, `PUT On Session` et `DELETE On Session`.

## Endpoints
- N'utilise que les endpoints listés dans la spec : `https://docs.realworld.show/specifications/backend/endpoints/`.
- Relis la section de l'endpoint (méthode, auth requise, optionnelle ou aucune, corps) avant chaque test.

## Organisation des fichiers (par endpoint)
- Séparer les scénarios nominaux et les scénarios d'erreur dans deux fichiers distincts :
  `specifications/api/<endpoint>_nominal.robot` et `specifications/api/<endpoint>_erreur.robot` (sans accent dans les noms de fichiers).
- Les mots-clés partagés entre les deux fichiers vont dans `fonctionnalites/<fonctionnalité>/mots_cles/<endpoint>_mots_cles.resource`
  (mots-clés de Suite Setup/Teardown, envoi de requête, assertions de statut/Content-Type/schéma/message).
- `expected_status=<code attendu>` sur les cas passants, `expected_status=any` puis assertion explicite sur les cas négatifs.

## Statuts
- Cas passant : `expected_status=<code attendu par la spec>`.
- Cas négatif : `expected_status=any`, puis assertion explicite sur le code.
- Format d'erreur 422 selon la spec : `{"errors": {"<champ>": ["<message>"]}}`. Messages de la spec : `can't be blank`, `is invalid`, `has already been taken`.
- 401, 403, 404 : la spec ne donne pas de corps. Vérifie uniquement le code, sauf validation humaine.

## Ce que chaque test vérifie
1. Le code de statut.
2. Le header `Content-Type`.
3. Le schéma JSON : `Validate Json By Schema File` (JSONLibrary). Schémas dans `tests/fonctionnalites/<f>/schemas/`, écrits uniquement à partir de la spec. Un champ absent de la spec ne doit pas apparaître dans le schéma.
4. Les valeurs métier (ce qui a été envoyé est bien renvoyé, compteurs, booléens `following` et `favorited`…).
5. L'effet de bord, vérifié par un second appel (ex. un article supprimé renvoie ensuite 404).
6. Les cas d'erreur pertinents : authentification absente, ressource inexistante, validation 422, droits 403.
Temps de réponse : pas d'assertion tant que l'humain n'a pas fixé de seuil.

## Logs
- Requête et réponse visibles dans le log, mais jamais le token ni un mot de passe. Si tu ne peux pas garantir le masquage : `TODO(vérif)` et question à l'humain.

## Données
- Préfixe `qa_1710_` + horodatage + aléa sur `username`, `email`, `title` et `body`.
- Teardown : `DELETE` des articles et commentaires créés. Les utilisateurs ne sont pas supprimables (pas d'endpoint).
- Appels sobres : l'API est publique et partagée. Pas de boucle de création massive sans validation.

## Avant de rendre
- `robocop format` puis `robocop check` : zéro erreur.
- Puis `robot --dryrun` uniquement. L'exécution réelle des tests est INTERDITE (règle 9 d'`AGENTS.md`).
