---
name: ecrire-test-e2e
description: À utiliser pour écrire ou modifier un test E2E (UI) RealWorld avec Robot Framework et Browser Library dans tests/fonctionnalites/*/specifications/e2e/, ainsi que les pages, composants et mots-clés UI associés.
---

# Écrire un test E2E (Browser Library)

Les règles de `AGENTS.md` s'appliquent en premier. Ce skill les complète.

## Navigateur et contexte
- `chromium`, headless en CI, headed autorisé en local.
- Import de Browser : garde `timeout` (défaut 10 s) et `strict` (défaut `True`). Ne les change pas sans validation.
- Traces uniquement en cas d'échec : `auto_delete_passed_tracing=True` à l'import, `tracing=True` sur `New Context`. Ouverture d'une trace : `rfbrowser show-trace <fichier>`.
- Capture d'écran en cas d'échec : comportement par défaut de Browser (`run_on_failure`), ne pas le désactiver.
- Mock ou interception réseau (mots-clés Browser étiquetés `Route`) : interdit pour l'instant.

## Navigation
- Lorsque l'application est déjà ouverte, naviguer en cliquant sur les liens et boutons de l'application (`Click`) plutôt qu'avec `Go To`.
- `Go To` est autorisé pour ouvrir l'application lorsqu'elle n'est pas encore ouverte, ainsi que pour forcer un rechargement complet lorsque la vérification exige une lecture fraîche du serveur (persistance après mise à jour).

## Authentification
- Setup : connexion par l'UI une seule fois, puis `Save Storage State` avec un `path` dans `.auth/`.
- Les tests : `New Context    storageState=<fichier .auth/>`.
- Un test qui vérifie la connexion elle-même part d'un contexte sans état.

## Sélecteurs (ordre de priorité)
1. Rôle ARIA + nom accessible : `Get Element By Role`.
2. `Get Element By` avec `Label`, `Placeholder`, `Text`, `Title`, `AltText` ou `TestId`.
3. CSS sur un attribut stable et signifiant (`id`, `name`, `href`, balise de composant Angular comme `app-auth-page`), utilisé comme conteneur.

INTERDIT : XPath, positions (`nth-child`, `nth=`, index), chaînes structurelles (`div > div`), classes de mise en forme.
Aucun sélecteur de niveau 1 à 3 trouvé dans le DOM réel : STOP, question à l'humain.
Vérifie chaque sélecteur dans le DOM réel avec l'outil Playwright. Ne te fie jamais à ta mémoire de l'application.

## Attentes (sans Sleep)
Autorisé (attente automatique) :
- actions Browser (`Click`, `Fill Text`…) : elles attendent l'actionnabilité ;
- assertions intégrées : `Get Text    <sel>    ==    <attendu>`, `Get Url`, `Get Element States`… avec opérateur ;
- `Wait For Elements State`, `Wait For Response`, `Wait For Load State`.
Soumis à validation : `Wait Until Keyword Succeeds`.
Interdit : `Sleep`, et toute lecture du DOM suivie d'une comparaison sans opérateur d'assertion.

## POM (un fichier par page)
- `tests/fonctionnalites/<f>/pages/<page>.resource` : sélecteurs en `*** Variables ***` et mots-clés d'action ou de vérification de la page.
- Les éléments partagés (en-tête, navigation) vont dans `tests/communs/composants/`.
- Le test n'appelle que des mots-clés métier en Gherkin, jamais directement Browser.

## Tests hybrides
- Les données préalables (utilisateur, article…) se préparent par l'API (RequestsLibrary) dans le setup, en réutilisant les mots-clés de `tests/fonctionnalites/*/mots_cles/` ou de `tests/communs/mots_cles/`.
- La vérification se fait dans l'UI.
- Le teardown supprime par l'API ce qui a été créé (articles, commentaires).

## Avant de rendre
- `robocop format` puis `robocop check` : zéro erreur.
- Aucun `TODO` : `robot --dryrun`, puis exécution réelle du fichier concerné.
