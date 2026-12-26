Language: French
*** Paramètres ***
Documentation     Cas de test du endpoint de connexion (POST /api/users/login).
Library           Collections
Resource          ../../../../config/variables.resource
Resource          ../../factories/utilisateur.resource

Mise En Place De Suite     Préparer Le Compte De Connexion
Démontage De Suite    Nettoyer La Session API

Étiquette De Test         api    smoke    exigence-connexion


*** Variables ***
${CHEMIN_SCHEMA_UTILISATEUR}    ${CURDIR}/../../schemas/utilisateur.json
${UTILISATEUR_TEST}             ${None}
${RÉPONSE_CONNEXION}            ${None}


*** Cas De Test ***
Un Utilisateur Enregistré Peut Se Connecter Avec Ses Identifiants
    [Documentation]    Happy path : une connexion avec un compte valide renvoie 200 et les
    ...    informations de l'utilisateur.
    Étant Donné Que Je Dispose D'Un Compte De Test Enregistré
    Lorsque Je Me Connecte Avec Les Identifiants Du Compte
    Alors La Réponse A Le Statut 200
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Utilisateur De La Spec
    Et La Réponse Contient Le Nom D'Utilisateur Du Compte
    Et La Réponse Contient L'Adresse E-Mail Du Compte
    Et La Réponse Contient Un Jeton D'Authentification Non Vide
    Et La Réponse Contient Une Biographie Nulle
    Et La Réponse Contient Une Image Nulle


*** Mots-Clés ***
Préparer Le Compte De Connexion
    [Documentation]    Enregistre un compte de test unique via l'API et garde ses identifiants pour la suite.
    &{utilisateur}=    Générer Un Utilisateur De Test
    Create Session    api    ${API_URL}
    VAR    &{corps_inscription}=    user=${utilisateur}
    ${réponse_inscription}=    POST On Session    api    /users    json=${corps_inscription}    expected_status=any
    ${statut_inscription}=    Convert To String    ${réponse_inscription.status_code}
    Should Be Equal    ${statut_inscription}    201
    VAR     ${UTILISATEUR_TEST}=    &{utilisateur}    scope=SUITE

Je Dispose D'Un Compte De Test Enregistré
    [Documentation]    Vérifie que le compte de test enregistré lors du Suite Setup est disponible.
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}

Je Me Connecte Avec Les Identifiants Du Compte
    [Documentation]    Envoie une requête POST /api/users/login avec l'e-mail et le mot de passe du compte.
    VAR    &{identifiants}=    email=${UTILISATEUR_TEST}[email]    password=${UTILISATEUR_TEST}[password]
    VAR    &{corps_connexion}=    user=${identifiants}
    ${réponse}=    POST On Session    api    /users/login    json=${corps_connexion}    expected_status=any
    VAR    ${RÉPONSE_CONNEXION}=    ${réponse}    scope=SUITE

La Réponse A Le Statut 200
    [Documentation]    Vérifie que le code de statut HTTP est 200.
    ${statut}=    Convert To String    ${RÉPONSE_CONNEXION.status_code}
    Should Be Equal    ${statut}    200

Le Type De Contenu De La Réponse Est Application/Json
    [Documentation]    Vérifie que l'en-tête Content-Type est application/json.
    ${content_type}=    Get From Dictionary    ${RÉPONSE_CONNEXION.headers}    Content-Type
    Should Contain    ${content_type}    application/json

La Réponse Respecte Le Schéma Utilisateur De La Spec
    [Documentation]    Valide que la réponse JSON correspond au schéma utilisateur défini dans la spec.
    VAR    ${corps_json}=    ${RÉPONSE_CONNEXION.json()}
    Validate Json By Schema File    ${corps_json}    ${CHEMIN_SCHEMA_UTILISATEUR}

La Réponse Contient Le Nom D'Utilisateur Du Compte
    [Documentation]    Vérifie que le nom d'utilisateur retourné correspond au compte utilisé pour la connexion.
    ${username_reçu}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.username
    Should Be Equal    ${username_reçu}[0]    ${UTILISATEUR_TEST}[username]

La Réponse Contient L'Adresse E-Mail Du Compte
    [Documentation]    Vérifie que l'adresse e-mail retournée correspond au compte utilisé pour la connexion.
    ${email_reçu}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.email
    Should Be Equal    ${email_reçu}[0]    ${UTILISATEUR_TEST}[email]

La Réponse Contient Un Jeton D'Authentification Non Vide
    [Documentation]    Vérifie que le jeton d'authentification est présent et non vide.
    ${token}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.token
    Should Not Be Empty    ${token}[0]

La Réponse Contient Une Biographie Nulle
    [Documentation]    Vérifie que le champ bio est nul dans la réponse.
    ${bio}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.bio
    Should Be Equal As Strings    ${bio}[0]    ${None}

La Réponse Contient Une Image Nulle
    [Documentation]    Vérifie que le champ image est nul dans la réponse.
    ${image}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.image
    Should Be Equal As Strings    ${image}[0]    ${None}

La Réponse Permet De Récupérer L'Utilisateur Courant Avec Le Jeton De Connexion
    [Documentation]    Vérifie l'effet de bord : le jeton de connexion permet d'appeler GET /api/user sur le compte.
    ${token}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.token
    VAR    &{headers_auth}=    Authorization=Token ${token}[0]
    ${réponse_user}=    GET On Session    api    /user    headers=${headers_auth}    expected_status=any
    ${statut_user}=    Convert To String    ${réponse_user.status_code}
    Should Be Equal    ${statut_user}    200
    ${username_récupéré}=    Get Value From Json    ${réponse_user.json()}    $.user.username
    Should Be Equal    ${username_récupéré}[0]    ${UTILISATEUR_TEST}[username]
    ${email_récupéré}=    Get Value From Json    ${réponse_user.json()}    $.user.email
    Should Be Equal    ${email_récupéré}[0]    ${UTILISATEUR_TEST}[email]

Nettoyer La Session API
    [Documentation]    Ferme la session HTTP pour éviter les fuites de ressources.
    Delete All Sessions
