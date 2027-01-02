Language: French

*** Paramètres ***
Documentation    Mots-clés partagés des suites de la fonctionnalité profil.

Ressource        ../../../communs/mots_cles/api_commun.resource


*** Variables ***
${IMAGE_PROFIL_TEST}          https://i.stack.imgur.com/xHWG8.jpg
${COMPTE_SUIVI}               ${None}
${JETON_COMPTE_SUIVI}         ${None}
${BIOGRAPHIE_COMPTE_SUIVI}    ${None}
${CHEMIN_SCHEMA_PROFIL}       ${CURDIR}/../schemas/profil_schema.json


*** Mots-Clés ***
Ouvrir La Session API
    [Documentation]    Ouvre une session HTTP dédiée aux tests d'abonnement de façon idempotente.
    Delete All Sessions
    Create Session    api    ${API_URL}

Préparer Le Compte Et Le Profil De Test
    [Documentation]    Enregistre un compte de test unique via l'API, lui assigne une biographie
    ...    et une image via PUT /api/user, puis conserve le compte et le jeton pour le test.
    ${jeton}=    Enregistrer Un Compte Et Récupérer Son Jeton
    ${biographie}=    Générer Une Valeur Unique    Biographie QA qa_1710_
    Mettre À Jour Le Profil Du Compte    ${jeton}    ${biographie}
    Enregistrer Le Compte De Test Pour Le Test    ${jeton}    ${biographie}

Mettre À Jour Le Profil Du Compte
    [Documentation]    Assigne une biographie et une image au compte via PUT /api/user.
    [Arguments]    ${jeton}    ${biographie}
    VAR    &{champs_profil}=    bio=${biographie}    image=${IMAGE_PROFIL_TEST}
    VAR    &{corps_maj}=    user=${champs_profil}
    VAR    &{headers_auth}=    Authorization=Token ${jeton}
    ${réponse}=    PUT On Session
    ...    api
    ...    /user
    ...    json=${corps_maj}
    ...    headers=${headers_auth}
    ...    expected_status=any
    Should Be Equal As Integers    ${réponse.status_code}    200

Enregistrer Le Compte De Test Pour Le Test
    [Documentation]    Conserve le compte enrichi et le jeton au niveau test.
    [Arguments]    ${jeton}    ${biographie}
    VAR    &{compte_profil}=    username=${UTILISATEUR_TEST}[username]
    ...    email=${UTILISATEUR_TEST}[email]
    ...    password=${UTILISATEUR_TEST}[password]
    ...    bio=${biographie}
    ...    image=${IMAGE_PROFIL_TEST}
    VAR    ${UTILISATEUR_TEST}=    &{compte_profil}    scope=TEST
    VAR    ${JETON_UTILISATEUR}=    ${jeton}    scope=TEST

Je Dispose D'un Compte Enregistré Avec Un Profil Complet
    [Documentation]    Vérifie que le compte de test avec biographie et image est disponible.
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}
    Should Not Be Empty    ${UTILISATEUR_TEST}[bio]
    Should Not Be Empty    ${UTILISATEUR_TEST}[image]

Enregistrer Un Second Compte Unique
    [Documentation]    Enregistre un second compte de test unique via POST /users et retourne
    ...    ses identifiants enrichis de son jeton, sans modifier ${UTILISATEUR_TEST}.
    &{compte}=    Générer Un Utilisateur De Test
    VAR    &{corps_inscription}=    user=${compte}
    ${réponse}=    POST On Session    api    /users    json=${corps_inscription}    expected_status=any
    Should Be Equal As Integers    ${réponse.status_code}    201
    ${jeton}=    Get Value From Json    ${réponse.json()}    $.user.token
    Should Not Be Empty    ${jeton}[0]
    VAR    &{compte_enrichi}=    username=${compte}[username]
    ...    email=${compte}[email]
    ...    password=${compte}[password]
    ...    token=${jeton}[0]
    RETURN    ${compte_enrichi}

Préparer Deux Comptes Pour Le Suivi
    [Documentation]    Crée via l'API les deux comptes uniques nécessaires au test d'abonnement :
    ...    le compte qui s'abonne et le compte cible avec une biographie et une image.
    Ouvrir La Session API
    ${jeton}=    Enregistrer Un Compte Et Récupérer Son Jeton
    VAR    ${JETON_UTILISATEUR}=    ${jeton}    scope=TEST
    &{compte_cible}=    Enregistrer Un Second Compte Unique
    ${biographie}=    Générer Une Valeur Unique    Biographie QA qa_1710_
    Mettre À Jour Le Profil Du Compte    ${compte_cible}[token]    ${biographie}
    VAR    &{profil_compte_suivi}=    username=${compte_cible}[username]
    ...    email=${compte_cible}[email]
    ...    password=${compte_cible}[password]
    ...    bio=${biographie}
    ...    image=${IMAGE_PROFIL_TEST}
    VAR    ${COMPTE_SUIVI}=    &{profil_compte_suivi}    scope=TEST
    VAR    ${JETON_COMPTE_SUIVI}=    ${compte_cible}[token]    scope=TEST
    VAR    ${BIOGRAPHIE_COMPTE_SUIVI}=    ${biographie}    scope=TEST

Je Dispose De Deux Comptes Distincts
    [Documentation]    Vérifie que les deux comptes uniques et le compte cible enrichi sont disponibles.
    Should Not Be Empty    ${JETON_UTILISATEUR}
    Should Not Be Empty    ${JETON_COMPTE_SUIVI}
    Should Not Be Empty    ${BIOGRAPHIE_COMPTE_SUIVI}
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}
    Should Not Be Equal    ${COMPTE_SUIVI}[email]    ${EMPTY}
    Should Not Be Equal    ${UTILISATEUR_TEST}[username]    ${COMPTE_SUIVI}[username]

Je M'Abonne Au Compte Via L'API
    [Documentation]    Envoie une requête POST /profiles/:username/follow avec l'en-tête Authorization: Token.
    VAR    &{headers_auth}=    Authorization=Token ${JETON_UTILISATEUR}
    ${réponse}=    POST On Session
    ...    api
    ...    /profiles/${COMPTE_SUIVI}[username]/follow
    ...    headers=${headers_auth}
    ...    expected_status=any
    VAR    ${RÉPONSE_API}=    ${réponse}    scope=TEST

Je Récupère Le Profil Du Compte Suivi Via L'API
    [Documentation]    Envoie une requête GET /profiles/:username pour vérifier l'effet de bord de l'abonnement.
    VAR    &{headers_auth}=    Authorization=Token ${JETON_UTILISATEUR}
    ${réponse}=    GET On Session
    ...    api
    ...    /profiles/${COMPTE_SUIVI}[username]
    ...    headers=${headers_auth}
    ...    expected_status=any
    VAR    ${RÉPONSE_API}=    ${réponse}    scope=TEST

La Réponse Respecte Le Schéma Profile De La Spec
    [Documentation]    Valide que la réponse JSON correspond au modèle Profile défini dans la spec.
    Validate Json By Schema File    ${RÉPONSE_API.json()}    ${CHEMIN_SCHEMA_PROFIL}

La Réponse Est Conforme Au Modèle Profile De La Spec
    [Documentation]    Vérifie que la racine ne contient que profile et que celui-ci ne contient
    ...    que les quatre champs du modèle Profile, sans donnée d'authentification.
    ${clés_racine}=    Get Dictionary Keys    ${RÉPONSE_API.json()}
    Length Should Be    ${clés_racine}    1
    Should Be Equal    ${clés_racine}[0]    profile
    ${profil}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile
    ${clés_profil}=    Get Dictionary Keys    ${profil}[0]
    Length Should Be    ${clés_profil}    4

Le Profil Contient Les Informations Du Compte Suivi
    [Documentation]    Vérifie que le profil retourné correspond au compte cible (username, bio, image).
    ${username_reçu}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile.username
    Should Be Equal    ${username_reçu}[0]    ${COMPTE_SUIVI}[username]
    ${bio_reçue}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile.bio
    Should Be Equal    ${bio_reçue}[0]    ${COMPTE_SUIVI}[bio]
    ${image_reçue}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile.image
    Should Be Equal    ${image_reçue}[0]    ${COMPTE_SUIVI}[image]

Le Compte Suivi Est Marqué Comme Suivi
    [Documentation]    Vérifie que le champ following est à true pour le compte suivi.
    ${following}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile.following
    Should Be Equal    ${following}[0]    ${True}

Nettoyer Le Suivi Et La Session API
    [Documentation]    Retire le lien d'abonnement par meilleur effort, puis ferme la session HTTP.
    VAR    &{headers_auth}=    Authorization=Token ${JETON_UTILISATEUR}
    DELETE On Session
    ...    api
    ...    /profiles/${COMPTE_SUIVI}[username]/follow
    ...    headers=${headers_auth}
    ...    expected_status=any
    Nettoyer La Session API
