Language: French
*** Paramètres ***
Documentation             Cas de test d'erreur du endpoint de connexion (POST /api/users/login).

Ressource                 ../../../../communs/mots_cles/api_commun.resource
Ressource                 ../../mots_cles/connexion_mots_cles.resource

Mise En Place De Suite    Préparer Le Compte De Connexion
Démontage De Suite        Nettoyer La Session API

Étiquette De Test         api    smoke    exigence-connexion-erreur


*** Cas De Test ***
Connexion Avec Un Champ E-Mail Vide
    [Documentation]    Un e-mail vide est rejeté avec 422 et le message can't be blank.
    [Étiquette]    exigence-connexion-erreur-01
    Étant Donné Que Je Dispose D'Un Compte De Test Enregistré
    Lorsque Je Tente De Me Connecter Avec Un Champ E-Mail Vide
    Alors La Réponse A Le Statut 422
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Erreur De La Spec
    Et Le Message D'Erreur Est    $.errors.email[0]    can't be blank

Connexion Avec Un E-Mail Inexistant
    [Documentation]    Un e-mail non enregistré est rejeté avec 401 et le message invalid.
    [Étiquette]    exigence-connexion-erreur-02
    Étant Donné Que Je Dispose D'Un Compte De Test Enregistré
    Lorsque Je Tente De Me Connecter Avec Un E-Mail Inexistant
    Alors La Réponse A Le Statut 401
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Erreur De La Spec
    Et Le Message D'Erreur Est    $.errors.credentials[0]    invalid

Connexion Avec Un Champ Mot De Passe Vide
    [Documentation]    Un mot de passe vide est rejeté avec 422 et le message can't be blank.
    [Étiquette]    exigence-connexion-erreur-03
    Étant Donné Que Je Dispose D'Un Compte De Test Enregistré
    Lorsque Je Tente De Me Connecter Avec Un Champ Mot De Passe Vide
    Alors La Réponse A Le Statut 422
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Erreur De La Spec
    Et Le Message D'Erreur Est    $.errors.password[0]    can't be blank

Connexion Avec Un Mot De Passe Incorrect
    [Documentation]    E-mail valide et mot de passe erroné sont rejetés avec 401 et le message invalid.
    [Étiquette]    exigence-connexion-erreur-04
    Étant Donné Que Je Dispose D'Un Compte De Test Enregistré
    Lorsque Je Tente De Me Connecter Avec Un Mot De Passe Incorrect
    Alors La Réponse A Le Statut 401
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Erreur De La Spec
    Et Le Message D'Erreur Est    $.errors.credentials[0]    invalid


*** Mots-Clés ***
Je Tente De Me Connecter Avec
    [Documentation]    Envoie une requête POST /api/users/login avec les identifiants fournis et conserve la réponse.
    [Arguments]    ${adresse_e_mail}    ${mot_de_passe}
    VAR    &{identifiants}=    email=${adresse_e_mail}    password=${mot_de_passe}
    VAR    &{corps_connexion}=    user=${identifiants}
    ${réponse}=    POST On Session    api    /users/login    json=${corps_connexion}    expected_status=any
    VAR    ${RÉPONSE_API}=    ${réponse}    scope=SUITE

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

La Réponse A Le Statut 401
    [Documentation]    Vérifie que le code de statut HTTP est 401.
    Should Be Equal As Integers    ${RÉPONSE_API.status_code}    401

La Réponse A Le Statut 422
    [Documentation]    Vérifie que le code de statut HTTP est 422.
    Should Be Equal As Integers    ${RÉPONSE_API.status_code}    422

Le Message D'erreur Est
    [Documentation]    Vérifie que le message d'erreur au chemin JSON indiqué correspond au message attendu.
    [Arguments]    ${chemin_json}    ${message_attendu}
    ${messages}=    Get Value From Json    ${RÉPONSE_API.json()}    ${chemin_json}
    Should Be Equal    ${messages}[0]    ${message_attendu}
