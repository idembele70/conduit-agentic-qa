Language: French

*** Paramètres ***
Documentation             Cas de test nominal du endpoint de récupération de l'utilisateur courant (GET /api/user).

Ressource                 ../../../../communs/mots_cles/api_commun.resource

Mise En Place De Suite    Préparer Le Compte Et Le Jeton De Test

Étiquette De Test         happy    exigence-utilisateur-courant


*** Cas De Test ***
Un Utilisateur Authentifié Peut Récupérer Ses Informations
    [Documentation]    Un appel GET /api/user avec un jeton valide renvoie 200
    ...    et les informations de l'utilisateur courant.
    [Étiquette]    cas-utilisateur-courant-nominal-01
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
    ${jeton}=    Enregistrer Un Compte Et Récupérer Son Jeton
    VAR    ${JETON_UTILISATEUR}=    ${jeton}    scope=SUITE

Je Récupère L'utilisateur Courant Via L'API
    [Documentation]    Envoie une requête GET /api/user avec l'en-tête Authorization: Token.
    VAR    &{headers_auth}=    Authorization=Token ${JETON_UTILISATEUR}
    ${réponse}=    GET On Session    api    /user    headers=${headers_auth}    expected_status=any
    VAR    ${RÉPONSE_API}=    ${réponse}    scope=SUITE

La Réponse Contient Le Jeton D'authentification Utilisé
    [Documentation]    Vérifie que le jeton retourné correspond à celui utilisé pour l'authentification.
    ${jeton_reçu}=    Get Value From Json    ${RÉPONSE_API.json()}    $.user.token
    Should Be Equal    ${jeton_reçu}[0]    ${JETON_UTILISATEUR}
