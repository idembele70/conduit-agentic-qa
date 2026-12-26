Language: French

*** Paramètres ***
Documentation             Cas de test du endpoint de récupération de l'utilisateur courant (GET /api/user).

Bibliothèque              Collections
Ressource                 ../../../../config/variables.resource
Ressource                 ../../../authentification/factories/utilisateur.resource

Mise En Place De Suite    Préparer Le Compte Et Le Jeton De Test
Démontage De Suite        Nettoyer La Session API

Étiquette De Test         api    smoke    exigence-utilisateur-courant


*** Variables ***
${CHEMIN_SCHEMA_UTILISATEUR}      ${CURDIR}/../../../authentification/schemas/utilisateur.json
${UTILISATEUR_TEST}               ${None}
${JETON_UTILISATEUR}              ${None}
${RÉPONSE_UTILISATEUR_COURANT}    ${None}


*** Cas De Test ***
Un Utilisateur Authentifié Peut Récupérer Ses Informations
    [Documentation]    Happy path : un appel GET /api/user avec un jeton valide renvoie 200
    ...    et les informations de l'utilisateur courant.
    Étant Donné Que Je Dispose D'un Compte Enregistré Et De Son Jeton
    Lorsque Je Récupère L'utilisateur Courant Via L'API
    Alors La Réponse A Le Statut 200
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Utilisateur De La Spec
    Et La Réponse Contient Le Nom D'utilisateur Du Compte
    Et La Réponse Contient L'adresse E-Mail Du Compte
    Et La Réponse Contient Le Jeton D'authentification Utilisé
    Et La Réponse Contient Une Biographie Nulle
    Et La Réponse Contient Une Image Nulle


*** Mots-Clés ***
Préparer Le Compte Et Le Jeton De Test
    [Documentation]    Enregistre un compte de test unique via l'API et conserve son jeton pour la suite.
    &{utilisateur}=    Générer Un Utilisateur De Test
    Create Session    api    ${API_URL}
    VAR    &{corps_inscription}=    user=${utilisateur}
    ${réponse_inscription}=    POST On Session    api    /users    json=${corps_inscription}    expected_status=any
    ${statut_inscription}=    Convert To String    ${réponse_inscription.status_code}
    Should Be Equal    ${statut_inscription}    201
    ${jeton}=    Get Value From Json    ${réponse_inscription.json()}    $.user.token
    Should Not Be Empty    ${jeton}[0]
    VAR    ${UTILISATEUR_TEST}=    &{utilisateur}    scope=SUITE
    VAR    ${JETON_UTILISATEUR}=    ${jeton}[0]    scope=SUITE

Je Dispose D'un Compte Enregistré Et De Son Jeton
    [Documentation]    Vérifie que le compte et le jeton préparés lors du Suite Setup sont disponibles.
    Should Not Be Empty    ${JETON_UTILISATEUR}
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}

Je Récupère L'utilisateur Courant Via L'API
    [Documentation]    Envoie une requête GET /api/user avec l'en-tête Authorization: Token.
    VAR    &{headers_auth}=    Authorization=Token ${JETON_UTILISATEUR}
    ${réponse}=    GET On Session    api    /user    headers=${headers_auth}    expected_status=any
    VAR    ${RÉPONSE_UTILISATEUR_COURANT}=    ${réponse}    scope=SUITE

La Réponse A Le Statut 200
    [Documentation]    Vérifie que le code de statut HTTP est 200.
    Should Be Equal As Integers    ${RÉPONSE_UTILISATEUR_COURANT.status_code}    200

Le Type De Contenu De La Réponse Est Application/Json
    [Documentation]    Vérifie que l'en-tête Content-Type est application/json.
    ${content_type}=    Get From Dictionary    ${RÉPONSE_UTILISATEUR_COURANT.headers}    Content-Type
    Should Contain    ${content_type}    application/json

La Réponse Respecte Le Schéma Utilisateur De La Spec
    [Documentation]    Valide que la réponse JSON correspond au schéma utilisateur défini dans la spec.
    VAR    ${corps_json}=    ${RÉPONSE_UTILISATEUR_COURANT.json()}
    Validate Json By Schema File    ${corps_json}    ${CHEMIN_SCHEMA_UTILISATEUR}

La Réponse Contient Le Nom D'utilisateur Du Compte
    [Documentation]    Vérifie que le nom d'utilisateur retourné correspond au compte authentifié.
    ${username_reçu}=    Get Value From Json    ${RÉPONSE_UTILISATEUR_COURANT.json()}    $.user.username
    Should Be Equal    ${username_reçu}[0]    ${UTILISATEUR_TEST}[username]

La Réponse Contient L'adresse E-Mail Du Compte
    [Documentation]    Vérifie que l'adresse e-mail retournée correspond au compte authentifié.
    ${email_reçu}=    Get Value From Json    ${RÉPONSE_UTILISATEUR_COURANT.json()}    $.user.email
    Should Be Equal    ${email_reçu}[0]    ${UTILISATEUR_TEST}[email]

La Réponse Contient Le Jeton D'authentification Utilisé
    [Documentation]    Vérifie que le jeton retourné correspond à celui utilisé pour l'authentification.
    ${jeton_reçu}=    Get Value From Json    ${RÉPONSE_UTILISATEUR_COURANT.json()}    $.user.token
    Should Be Equal    ${jeton_reçu}[0]    ${JETON_UTILISATEUR}

La Réponse Contient Une Biographie Nulle
    [Documentation]    Vérifie que le champ bio est nul dans la réponse.
    ${bio}=    Get Value From Json    ${RÉPONSE_UTILISATEUR_COURANT.json()}    $.user.bio
    Should Be Equal As Strings    ${bio}[0]    ${None}

La Réponse Contient Une Image Nulle
    [Documentation]    Vérifie que le champ image est nul dans la réponse.
    ${image}=    Get Value From Json    ${RÉPONSE_UTILISATEUR_COURANT.json()}    $.user.image
    Should Be Equal As Strings    ${image}[0]    ${None}

Nettoyer La Session API
    [Documentation]    Ferme la session HTTP pour éviter les fuites de ressources.
    Delete All Sessions
