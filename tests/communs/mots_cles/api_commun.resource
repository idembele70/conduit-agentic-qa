Language: French

*** Paramètres ***
Documentation    Mots-clés partagés des suites API (assertions sur la réponse HTTP).

Ressource        ../../config/api_config.resource
Ressource        ../../fonctionnalites/authentification/donnees/utilisateur.resource


*** Variables ***
${RÉPONSE_API}                  ${None}
${JETON_UTILISATEUR}            ${None}
${CHEMIN_SCHEMA_UTILISATEUR}    ${CURDIR}/../../fonctionnalites/authentification/schemas/utilisateur.json
${CHEMIN_SCHEMA_ERREUR}         ${CURDIR}/../../fonctionnalites/authentification/schemas/erreur.json


*** Mots-Clés ***
La Réponse A Le Statut 200
    [Documentation]    Vérifie que le code de statut HTTP est 200.
    Should Be Equal As Integers    ${RÉPONSE_API.status_code}    200

Le Type De Contenu De La Réponse Est Application/Json
    [Documentation]    Vérifie que l'en-tête Content-Type est application/json.
    ${content_type}=    Get From Dictionary    ${RÉPONSE_API.headers}    Content-Type
    Should Contain    ${content_type}    application/json

La Réponse Respecte Le Schéma Utilisateur De La Spec
    [Documentation]    Valide que la réponse JSON correspond au schéma utilisateur défini dans la spec.
    VAR    ${corps_json}=    ${RÉPONSE_API.json()}
    Validate Json By Schema File    ${corps_json}    ${CHEMIN_SCHEMA_UTILISATEUR}

La Réponse Respecte Le Schéma Erreur De La Spec
    [Documentation]    Valide que la réponse JSON correspond au modèle GenericErrorModel de la spec.
    Validate Json By Schema File    ${RÉPONSE_API.json()}    ${CHEMIN_SCHEMA_ERREUR}

La Réponse Contient Le Nom D'utilisateur Du Compte
    [Documentation]    Vérifie que le nom d'utilisateur retourné correspond au compte utilisé.
    ${username_reçu}=    Get Value From Json    ${RÉPONSE_API.json()}    $.user.username
    Should Be Equal    ${username_reçu}[0]    ${UTILISATEUR_TEST}[username]

La Réponse Contient L'adresse E-Mail Du Compte
    [Documentation]    Vérifie que l'adresse e-mail retournée correspond au compte utilisé.
    ${email_reçu}=    Get Value From Json    ${RÉPONSE_API.json()}    $.user.email
    Should Be Equal    ${email_reçu}[0]    ${UTILISATEUR_TEST}[email]

La Réponse Contient Un Jeton D'authentification Non Vide
    [Documentation]    Vérifie que le jeton d'authentification est présent et non vide.
    ${token}=    Get Value From Json    ${RÉPONSE_API.json()}    $.user.token
    Should Not Be Empty    ${token}[0]

La Réponse Contient Une Biographie Nulle
    [Documentation]    Vérifie que le champ bio est nul dans la réponse.
    ${bio}=    Get Value From Json    ${RÉPONSE_API.json()}    $.user.bio
    Should Be Equal As Strings    ${bio}[0]    ${None}

La Réponse Contient Une Image Nulle
    [Documentation]    Vérifie que le champ image est nul dans la réponse.
    ${image}=    Get Value From Json    ${RÉPONSE_API.json()}    $.user.image
    Should Be Equal As Strings    ${image}[0]    ${None}

Nettoyer La Session API
    [Documentation]    Ferme la session HTTP pour éviter les fuites de ressources.
    Delete All Sessions

Enregistrer Un Compte Et Récupérer Son Jeton
    [Documentation]    Enregistre un compte de test unique via POST /api/users, conserve ses
    ...    identifiants au niveau suite et retourne son jeton d'authentification.
    &{compte}=    Générer Un Utilisateur De Test
    Create Session    api    ${API_URL}
    VAR    &{corps_inscription}=    user=${compte}
    ${réponse}=    POST On Session    api    /users    json=${corps_inscription}    expected_status=any
    Should Be Equal As Integers    ${réponse.status_code}    201
    ${jeton}=    Get Value From Json    ${réponse.json()}    $.user.token
    Should Not Be Empty    ${jeton}[0]
    VAR    ${UTILISATEUR_TEST}=    &{compte}    scope=SUITE
    RETURN    ${jeton}[0]

Je Dispose D'un Compte Enregistré Et De Son Jeton
    [Documentation]    Vérifie que le compte et le jeton préparés en mise en place sont disponibles.
    Should Not Be Empty    ${JETON_UTILISATEUR}
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}
