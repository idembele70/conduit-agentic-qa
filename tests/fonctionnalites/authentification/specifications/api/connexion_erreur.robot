Language: French
*** Paramètres ***
Documentation             Cas de test d'erreur du endpoint de connexion (POST /api/users/login).

Ressource                 ../../../../config/api_config.resource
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
