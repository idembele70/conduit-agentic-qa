Language: French

*** Paramètres ***
Documentation        Cas de test nominal du endpoint de création de compte (POST /api/users).

Ressource            ../../../../communs/mots_cles/api_commun.resource
Ressource            ../../donnees/utilisateur.resource

Étiquette De Test    happy    exigence-creation-compte-nominal


*** Variables ***
${TOKEN_UTILISATEUR}    ${None}


*** Cas De Test ***
Un Nouvel Utilisateur Peut Créer Son Compte
    [Documentation]    Vérifie qu'un nouvel utilisateur peut créer son compte et que le compte est bien persisté.
    [Étiquette]    smoke    cas-creation-compte-nominal-01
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
La Réponse A Le Statut 201
    [Documentation]    Vérifie que le code de statut HTTP est 201.
    Should Be Equal As Integers    ${RÉPONSE_API.status_code}    201

Je Crée Le Compte Via L'API
    [Documentation]    Envoie une requête POST pour créer le compte utilisateur.
    VAR    &{corps_requete}=    user=${UTILISATEUR_TEST}
    Create Session    api    ${API_URL}
    ${réponse}=    POST On Session    api    /users    json=${corps_requete}    expected_status=any
    VAR    ${RÉPONSE_API}=    ${réponse}    scope=SUITE

La Réponse Contient Le Nom D'utilisateur Et L'adresse E-mail Envoyé
    [Documentation]    Vérifie que le nom d'utilisateur et l'adresse e-mail retournés correspondent à ceux envoyés.
    La Réponse Contient Le Nom D'utilisateur Du Compte
    La Réponse Contient L'adresse E-Mail Du Compte

Le Compte Est Vérifiable Via L'endpoint Utilisateur Courant
    [Documentation]    Vérifie l'effet de bord persistant : le compte créé est accessible via GET /user avec le token.
    ${token}=    Get Value From Json    ${RÉPONSE_API.json()}    $.user.token
    VAR    ${TOKEN_UTILISATEUR}=    ${token}[0]    scope=SUITE
    VAR    &{headers_auth}=    Authorization=Token ${TOKEN_UTILISATEUR}
    ${réponse_get}=    GET On Session    api    /user    headers=${headers_auth}    expected_status=any
    ${statut_get}=    Convert To String    ${réponse_get.status_code}
    Should Be Equal    ${statut_get}    200
    ${username_récupéré}=    Get Value From Json    ${réponse_get.json()}    $.user.username
    Should Be Equal    ${username_récupéré}[0]    ${UTILISATEUR_TEST}[username]
    ${email_récupéré}=    Get Value From Json    ${réponse_get.json()}    $.user.email
    Should Be Equal    ${email_récupéré}[0]    ${UTILISATEUR_TEST}[email]
