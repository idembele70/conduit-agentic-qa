Language: French

*** Settings ***
Documentation     Cas de test du endpoint de création de compte (POST /api/users).
Library           Collections
Resource          ../../../../config/variables.resource
Resource          ../../factories/utilisateur.resource

Test Setup        Préparer La Configuration De L'Environnement
Test Teardown     Nettoyer La Session API

Test Tags         api    smoke    À COMPLÉTER

*** Variables ***
${CHEMIN_SCHEMA_UTILISATEUR}    ${CURDIR}/../../schemas/utilisateur.json

*** Test Cases ***
Un Nouvel Utilisateur Peut Créer Son Compte
    [Documentation]    Vérifie qu'un nouvel utilisateur peut créer son compte et que le compte est bien persisté.
    Étant donné que je dispose d'un utilisateur de test unique
    Quand je crée le compte via l'API
    Alors la réponse a le statut 201
    Et le type de contenu de la réponse est application/json
    Et la réponse respecte le schéma utilisateur de la spec
    Et la réponse contient le nom d'utilisateur envoyé
    Et la réponse contient l'adresse e-mail envoyée
    Et la réponse contient un jeton d'authentification non vide
    Et la réponse contient une biographie nulle
    Et la réponse contient une image nulle
    Et le compte est vérifiable via l'endpoint utilisateur courant

*** Keywords ***
Étant donné que je dispose d'un utilisateur de test unique
    [Documentation]    Crée un utilisateur de test unique avec identifiants uniques.
    &{utilisateur}=    Générer Un Utilisateur De Test
    Set Suite Variable    ${UTILISATEUR_TEST}    &{utilisateur}

Quand je crée le compte via l'API
    [Documentation]    Envoie une requête POST pour créer le compte utilisateur.
    &{corps_requete}=    Create Dictionary    user=${UTILISATEUR_TEST}
    Create Session    api    ${API_URL}
    ${réponse}=    POST On Session    api    /users    json=${corps_requete}    expected_status=any
    Set Suite Variable    ${RÉPONSE_CREATION}    ${réponse}

Alors la réponse a le statut 201
    [Documentation]    Vérifie que le code de statut HTTP est 201.
    ${statut}=    Convert To String    ${RÉPONSE_CREATION.status_code}
    Should Be Equal    ${statut}    201

Et le type de contenu de la réponse est application/json
    [Documentation]    Vérifie que l'en-tête Content-Type est application/json.
    ${content_type}=    Get From Dictionary    ${RÉPONSE_CREATION.headers}    Content-Type
    Should Contain    ${content_type}    application/json

Et la réponse respecte le schéma utilisateur de la spec
    [Documentation]    Valide que la réponse JSON correspond au schéma utilisateur défini dans la spec.
    ${corps_json}=    Set Variable    ${RÉPONSE_CREATION.json()}
    Validate Json By Schema File    ${corps_json}    ${CHEMIN_SCHEMA_UTILISATEUR}

Et la réponse contient le nom d'utilisateur envoyé
    [Documentation]    Vérifie que le nom d'utilisateur retourné correspond à celui envoyé.
    ${username_reçu}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.username
    Should Be Equal    ${username_reçu}[0]    ${UTILISATEUR_TEST}[username]

Et la réponse contient l'adresse e-mail envoyée
    [Documentation]    Vérifie que l'adresse e-mail retournée correspond à celle envoyée.
    ${email_reçu}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.email
    Should Be Equal    ${email_reçu}[0]    ${UTILISATEUR_TEST}[email]

Et la réponse contient un jeton d'authentification non vide
    [Documentation]    Vérifie que le token d'authentification est présent et non vide.
    ${token}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.token
    Should Not Be Empty    ${token}[0]
    Set Suite Variable    ${TOKEN_UTILISATEUR}    ${token}[0]

Et la réponse contient une biographie nulle
    [Documentation]    Vérifie que le champ bio est nul dans la réponse.
    ${bio}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.bio
    Should Be Equal As Strings    ${bio}[0]    ${None}

Et la réponse contient une image nulle
    [Documentation]    Vérifie que le champ image est nul dans la réponse.
    ${image}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.image
    Should Be Equal As Strings    ${image}[0]    ${None}

Et le compte est vérifiable via l'endpoint utilisateur courant
    [Documentation]    Vérifie l'effet de bord persistant : le compte créé est accessible via GET /user avec le token.
    &{headers_auth}=    Create Dictionary    Authorization=Token ${TOKEN_UTILISATEUR}
    ${réponse_get}=    GET On Session    api    /user    headers=${headers_auth}    expected_status=any
    ${statut_get}=    Convert To String    ${réponse_get.status_code}
    Should Be Equal    ${statut_get}    200
    ${username_récupéré}=    Get Value From Json    ${réponse_get.json()}    $.user.username
    Should Be Equal    ${username_récupéré}[0]    ${UTILISATEUR_TEST}[username]
    ${email_récupéré}=    Get Value From Json    ${réponse_get.json()}    $.user.email
    Should Be Equal    ${email_récupéré}[0]    ${UTILISATEUR_TEST}[email]

Nettoyer La Session API
    [Documentation]    Ferme la session HTTP pour éviter les fuites de ressources.
    Delete All Sessions