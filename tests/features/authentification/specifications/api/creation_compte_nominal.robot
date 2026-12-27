Language: French

*** Paramètres ***
Documentation        Cas de test du endpoint de création de compte (POST /api/users).

Bibliothèque         Collections
Ressource            ../../../../config/variables.resource
Ressource            ../../factories/utilisateur.resource

Démontage De Test    Nettoyer La Session API

Étiquette De Test    api    smoke    exigence-creation-compte-nominal


*** Variables ***
${CHEMIN_SCHEMA_UTILISATEUR}    ${CURDIR}/../../schemas/utilisateur.json
${UTILISATEUR_TEST}             ${None}
${RÉPONSE_CREATION}             ${None}
${TOKEN_UTILISATEUR}            ${None}


*** Cas De Test ***
Un Nouvel Utilisateur Peut Créer Son Compte
    [Documentation]    Vérifie qu'un nouvel utilisateur peut créer son compte et que le compte est bien persisté.
    [Étiquette]    exigence-creation-compte-nominal-01
    Étant Donné Que Je Dispose D'un Utilisateur De Test Unique
    Quand Je Crée Le Compte Via L'API
    Alors La Réponse A Le Statut 201
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Utilisateur De La Spec
    Et La Réponse Contient Le Nom D'utilisateur Et L'adresse E-mail Envoyé
    Et La Réponse Contient Un Jeton D'authentification Non Vide
    Et La Réponse Contient Une Biographie Nulle
    Et La Réponse Contient Une Image Nulle
    Et Le Compte Est Vérifiable Via L'endpoint Utilisateur Courant


*** Mots-Clés ***
Je Dispose D'un Utilisateur De Test Unique
    [Documentation]    Crée un utilisateur de test unique avec identifiants uniques.
    &{utilisateur}=    Générer Un Utilisateur De Test
    VAR    ${UTILISATEUR_TEST}=    &{utilisateur}    scope=SUITE

Je Crée Le Compte Via L'API
    [Documentation]    Envoie une requête POST pour créer le compte utilisateur.
    VAR    &{corps_requete}=    user=${UTILISATEUR_TEST}
    Create Session    api    ${API_URL}
    ${réponse}=    POST On Session    api    /users    json=${corps_requete}    expected_status=any
    VAR    ${RÉPONSE_CREATION}=    ${réponse}    scope=SUITE

La Réponse A Le Statut 201
    [Documentation]    Vérifie que le code de statut HTTP est 201.
    ${statut}=    Convert To String    ${RÉPONSE_CREATION.status_code}
    Should Be Equal    ${statut}    201

Le Type De Contenu De La Réponse Est Application/Json
    [Documentation]    Vérifie que l'en-tête Content-Type est application/json.
    ${content_type}=    Get From Dictionary    ${RÉPONSE_CREATION.headers}    Content-Type
    Should Contain    ${content_type}    application/json

La Réponse Respecte Le Schéma Utilisateur De La Spec
    [Documentation]    Valide que la réponse JSON correspond au schéma utilisateur défini dans la spec.
    VAR    ${corps_json}=    ${RÉPONSE_CREATION.json()}
    Validate Json By Schema File    ${corps_json}    ${CHEMIN_SCHEMA_UTILISATEUR}

La Réponse Contient Le Nom D'utilisateur Et L'adresse E-mail Envoyé
    [Documentation]    Vérifie que le nom d'utilisateur et l'adresse e-mail retourné correspond à celui envoyé.
    ${username_reçu}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.username
    Should Be Equal    ${username_reçu}[0]    ${UTILISATEUR_TEST}[username]
    ${email_reçu}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.email
    Should Be Equal    ${email_reçu}[0]    ${UTILISATEUR_TEST}[email]

La Réponse Contient Un Jeton D'authentification Non Vide
    [Documentation]    Vérifie que le token d'authentification est présent et non vide.
    ${token}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.token
    Should Not Be Empty    ${token}[0]
    VAR    ${TOKEN_UTILISATEUR}=    ${token}[0]    scope=SUITE

La Réponse Contient Une Biographie Nulle
    [Documentation]    Vérifie que le champ bio est nul dans la réponse.
    ${bio}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.bio
    Should Be Equal As Strings    ${bio}[0]    ${None}

La Réponse Contient Une Image Nulle
    [Documentation]    Vérifie que le champ image est nul dans la réponse.
    ${image}=    Get Value From Json    ${RÉPONSE_CREATION.json()}    $.user.image
    Should Be Equal As Strings    ${image}[0]    ${None}

Le Compte Est Vérifiable Via L'endpoint Utilisateur Courant
    [Documentation]    Vérifie l'effet de bord persistant : le compte créé est accessible via GET /user avec le token.
    VAR    &{headers_auth}=    Authorization=Token ${TOKEN_UTILISATEUR}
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
