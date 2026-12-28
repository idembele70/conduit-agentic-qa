Language: French
*** Paramètres ***
Documentation    Mots-clés partagés des cas de test du endpoint de connexion (POST /api/users/login).

Bibliothèque     Collections
Bibliothèque     JSONLibrary
Ressource        ../../../config/variables.resource
Ressource        ../fabriques/utilisateur.resource


*** Variables ***
${CHEMIN_SCHEMA_ERREUR}    ${CURDIR}/../schemas/erreur.json
${UTILISATEUR_TEST}        ${None}
${RÉPONSE_CONNEXION}       ${None}


*** Mots-Clés ***
Préparer Le Compte De Connexion
    [Documentation]    Enregistre un compte de test unique via l'API et garde ses identifiants pour la suite.
    &{utilisateur}=    Générer Un Utilisateur De Test
    Create Session    api    ${API_URL}
    VAR    &{corps_inscription}=    user=${utilisateur}
    ${réponse_inscription}=    POST On Session    api    /users    json=${corps_inscription}    expected_status=any
    ${statut_inscription}=    Convert To String    ${réponse_inscription.status_code}
    Should Be Equal    ${statut_inscription}    201
    VAR    ${UTILISATEUR_TEST}=    &{utilisateur}    scope=SUITE

Nettoyer La Session API
    [Documentation]    Ferme la session HTTP pour éviter les fuites de ressources.
    Delete All Sessions

Je Dispose D'Un Compte De Test Enregistré
    [Documentation]    Vérifie que le compte de test enregistré lors du Suite Setup est disponible.
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}

Je Tente De Me Connecter Avec
    [Documentation]    Envoie une requête POST /api/users/login avec les identifiants fournis et conserve la réponse.
    [Arguments]    ${adresse_e_mail}    ${mot_de_passe}
    VAR    &{identifiants}=    email=${adresse_e_mail}    password=${mot_de_passe}
    VAR    &{corps_connexion}=    user=${identifiants}
    ${réponse}=    POST On Session    api    /users/login    json=${corps_connexion}    expected_status=any
    VAR    ${RÉPONSE_CONNEXION}=    ${réponse}    scope=SUITE

Je Tente De Me Connecter Avec Un Champ E-Mail Vide
    [Documentation]    Tente une connexion avec un e-mail vide et le mot de passe du compte enregistré.
    Je Tente De Me Connecter Avec    ${EMPTY}    ${UTILISATEUR_TEST}[password]

Je Tente De Me Connecter Avec Un E-Mail Inexistant
    [Documentation]    Tente une connexion avec un e-mail généré mais jamais enregistré.
    &{utilisateur_inexistant}=    Générer Un Utilisateur De Test
    VAR    ${adresse_e_mail_inexistante}=    ${utilisateur_inexistant}[username]_inexistant@${DOMAINE_E_MAIL_TEST}
    Je Tente De Me Connecter Avec    ${adresse_e_mail_inexistante}    ${utilisateur_inexistant}[password]

Je Tente De Me Connecter Avec Un Champ Mot De Passe Vide
    [Documentation]    Tente une connexion avec l'e-mail du compte enregistré et un mot de passe vide.
    Je Tente De Me Connecter Avec    ${UTILISATEUR_TEST}[email]    ${EMPTY}

Je Tente De Me Connecter Avec Un Mot De Passe Incorrect
    [Documentation]    Tente une connexion avec l'e-mail du compte enregistré et un mot de passe erroné.
    Je Tente De Me Connecter Avec    ${UTILISATEUR_TEST}[email]    MotDePasseIncorrect123!

La Réponse A Le Statut 200
    [Documentation]    Vérifie que le code de statut HTTP est 200.
    Should Be Equal As Integers    ${RÉPONSE_CONNEXION.status_code}    200

La Réponse A Le Statut 401
    [Documentation]    Vérifie que le code de statut HTTP est 401.
    Should Be Equal As Integers    ${RÉPONSE_CONNEXION.status_code}    401

La Réponse A Le Statut 422
    [Documentation]    Vérifie que le code de statut HTTP est 422.
    Should Be Equal As Integers    ${RÉPONSE_CONNEXION.status_code}    422

Le Type De Contenu De La Réponse Est Application/Json
    [Documentation]    Vérifie que l'en-tête Content-Type est application/json.
    ${content_type}=    Get From Dictionary    ${RÉPONSE_CONNEXION.headers}    Content-Type
    Should Contain    ${content_type}    application/json

La Réponse Respecte Le Schéma Erreur De La Spec
    [Documentation]    Valide que la réponse JSON correspond au schéma GenericErrorModel de la spec.
    VAR    ${corps_json}=    ${RÉPONSE_CONNEXION.json()}
    Validate Json By Schema File    ${corps_json}    ${CHEMIN_SCHEMA_ERREUR}

Le Message D'Erreur Est
    [Documentation]    Vérifie que le message d'erreur au chemin JSON indiqué correspond au message attendu.
    [Arguments]    ${chemin_json}    ${message_attendu}
    ${messages}=    Get Value From Json    ${RÉPONSE_CONNEXION.json()}    ${chemin_json}
    Should Be Equal    ${messages}[0]    ${message_attendu}
