Language: French
*** Paramètres ***
Documentation     Cas de test du endpoint de connexion (POST /api/users/login).
Library           Collections
Resource          ../../../../config/variables.resource
Resource          ../../factories/utilisateur.resource

Suite Setup       Préparer Le Compte De Connexion
Suite Teardown    Nettoyer La Session API

Test Tags         api    smoke    À COMPLÉTER

*** Variables ***
${CHEMIN_SCHEMA_UTILISATEUR}    ${CURDIR}/../../schemas/utilisateur.json

*** Cas de test ***
Un Utilisateur Enregistré Peut Se Connecter Avec Ses Identifiants
    [Documentation]    Happy path : une connexion avec un compte valide renvoie 200 et les informations de l'utilisateur.
    Étant donné que je dispose d'un compte de test enregistré
    Quand je me connecte avec les identifiants du compte
    Alors la réponse a le statut 200
    Et le type de contenu de la réponse est application/json
    Et la réponse respecte le schéma utilisateur de la spec
    Et la réponse contient le nom d'utilisateur du compte
    Et la réponse contient l'adresse e-mail du compte
    Et la réponse contient un jeton d'authentification non vide
    Et la réponse contient une biographie nulle
    Et la réponse contient une image nulle

Le Jeton De La Connexion Permet D'Accéder À L'Utilisateur Courant
    [Documentation]    Happy path : le jeton retourné par la connexion donne accès à l'endpoint de l'utilisateur courant.
    Étant donné que je dispose d'un compte de test enregistré
    Quand je me connecte avec les identifiants du compte
    Alors je peux récupérer l'utilisateur courant avec le jeton de connexion

*** Mots-clés ***
Préparer Le Compte De Connexion
    [Documentation]    Enregistre un compte de test unique via l'API et garde ses identifiants pour la suite.
    Préparer La Configuration De L'Environnement
    &{utilisateur}=    Générer Un Utilisateur De Test
    Create Session    api    ${API_URL}
    &{corps_inscription}=    Create Dictionary    user=${utilisateur}
    ${réponse_inscription}=    POST On Session    api    /users    json=${corps_inscription}    expected_status=any
    ${statut_inscription}=    Convert To String    ${réponse_inscription.status_code}
    Should Be Equal    ${statut_inscription}    201
    Set Suite Variable    ${UTILISATEUR_TEST}    &{utilisateur}

# TODO(vérif): RequestsLibrary 0.9.7 journalise le corps des requêtes et des réponses au niveau INFO dans results/ (mot de passe et jeton visibles). results/ est gitignoré. À confirmer avec l'humain si le masquage est requis.

Étant donné que je dispose d'un compte de test enregistré
    [Documentation]    Vérifie que le compte de test enregistré lors du Suite Setup est disponible.
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}

Quand je me connecte avec les identifiants du compte
    [Documentation]    Envoie une requête POST /api/users/login avec l'e-mail et le mot de passe du compte.
    &{identifiants}=    Create Dictionary    email=${UTILISATEUR_TEST}[email]    password=${UTILISATEUR_TEST}[password]
    &{corps_connexion}=    Create Dictionary    user=${identifiants}
    ${réponse}=    POST On Session    api    /users/login    json=${corps_connexion}    expected_status=any
    Set Suite Variable    ${RÉPONSE_CONNEXION}    ${réponse}

Alors la réponse a le statut 200
    [Documentation]    Vérifie que le code de statut HTTP est 200.
    ${statut}=    Convert To String    ${RÉPONSE_CONNEXION.status_code}
    Should Be Equal    ${statut}    200

Et le type de contenu de la réponse est application/json
    [Documentation]    Vérifie que l'en-tête Content-Type est application/json.
    ${content_type}=    Get From Dictionary    ${RÉPONSE_CONNEXION.headers}    Content-Type
    Should Contain    ${content_type}    application/json

Et la réponse respecte le schéma utilisateur de la spec
    [Documentation]    Valide que la réponse JSON correspond au schéma utilisateur défini dans la spec.
    ${corps_json}=    Set Variable    ${RÉPONSE_CONNEXION.json()}
    Validate Json By Schema File    ${corps_json}    ${CHEMIN_SCHEMA_UTILISATEUR}

Et la réponse contient le nom d'utilisateur du compte
    [Documentation]    Vérifie que le nom d'utilisateur retourné correspond au compte utilisé pour la connexion.
    ${username_reçu}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.username
    Should Be Equal    ${username_reçu}[0]    ${UTILISATEUR_TEST}[username]

Et la réponse contient l'adresse e-mail du compte
    [Documentation]    Vérifie que l'adresse e-mail retournée correspond au compte utilisé pour la connexion.
    ${email_reçu}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.email
    Should Be Equal    ${email_reçu}[0]    ${UTILISATEUR_TEST}[email]

Et la réponse contient un jeton d'authentification non vide
    [Documentation]    Vérifie que le jeton d'authentification est présent et non vide.
    ${token}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.token
    Should Not Be Empty    ${token}[0]

Et la réponse contient une biographie nulle
    [Documentation]    Vérifie que le champ bio est nul dans la réponse.
    ${bio}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.bio
    Should Be Equal As Strings    ${bio}[0]    ${None}

Et la réponse contient une image nulle
    [Documentation]    Vérifie que le champ image est nul dans la réponse.
    ${image}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.image
    Should Be Equal As Strings    ${image}[0]    ${None}

Alors je peux récupérer l'utilisateur courant avec le jeton de connexion
    [Documentation]    Vérifie l'effet de bord : le jeton de connexion permet d'appeler GET /api/user sur le compte.
    ${token}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    $.user.token
    &{headers_auth}=    Create Dictionary    Authorization=Token ${token}[0]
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