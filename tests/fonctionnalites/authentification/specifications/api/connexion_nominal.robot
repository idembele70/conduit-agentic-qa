Language: French

*** Paramètres ***
Documentation             Cas de test nominal du endpoint de connexion (POST /api/users/login).

Ressource                 ../../../../communs/mots_cles/api_commun.resource
Ressource                 ../../mots_cles/connexion_mots_cles.resource

Mise En Place De Suite    Préparer Le Compte De Connexion

Étiquette De Test         happy    exigence-connexion


*** Cas De Test ***
Un Utilisateur Enregistré Peut Se Connecter Avec Ses Identifiants
    [Documentation]    Happy path : une connexion avec un compte valide renvoie 200 et les
    ...    informations de l'utilisateur.
    [Étiquette]    smoke    cas-connexion-nominal-01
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
Je Me Connecte Avec Les Identifiants Du Compte
    [Documentation]    Envoie une requête POST /api/users/login avec l'e-mail et le mot de passe du compte.
    VAR    &{identifiants}=    email=${UTILISATEUR_TEST}[email]    password=${UTILISATEUR_TEST}[password]
    VAR    &{corps_connexion}=    user=${identifiants}
    ${réponse}=    POST On Session    api    /users/login    json=${corps_connexion}    expected_status=any
    VAR    ${RÉPONSE_API}=    ${réponse}    scope=SUITE

La Réponse Permet De Récupérer L'Utilisateur Courant Avec Le Jeton De Connexion
    [Documentation]    Vérifie l'effet de bord : le jeton de connexion permet d'appeler GET /api/user sur le compte.
    ${token}=    Get Value From Json    ${RÉPONSE_API.json()}    $.user.token
    VAR    &{headers_auth}=    Authorization=Token ${token}[0]
    ${réponse_user}=    GET On Session    api    /user    headers=${headers_auth}    expected_status=any
    ${statut_user}=    Convert To String    ${réponse_user.status_code}
    Should Be Equal    ${statut_user}    200
    ${username_récupéré}=    Get Value From Json    ${réponse_user.json()}    $.user.username
    Should Be Equal    ${username_récupéré}[0]    ${UTILISATEUR_TEST}[username]
    ${email_récupéré}=    Get Value From Json    ${réponse_user.json()}    $.user.email
    Should Be Equal    ${email_récupéré}[0]    ${UTILISATEUR_TEST}[email]
