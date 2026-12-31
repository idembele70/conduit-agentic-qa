Language: French

*** Paramètres ***
Documentation            Cas de test nominaux E2E de mise à jour des informations de l'utilisateur,
...                      un cas par champ modifiable du formulaire « Your Settings ».

Ressource                ../../../../communs/mots_cles/e2e_commun.resource
Ressource                ../../../../communs/composants/en_tete.resource
Ressource                ../../../authentification/pages/connexion.resource
Ressource                ../../pages/parametres.resource
Ressource                ../../mots_cles/utilisateur_mot_cles.resource

Mise En Place De Test    Je Prépare Un Compte De Test Pour La Mise À Jour
Démontage De Test        Nettoyer La Session Navigateur Et API

Étiquette De Test        e2e    happy    exigence-mise-a-jour-utilisateur


*** Cas De Test ***
Un Utilisateur Peut Mettre À Jour Son Image De Profil
    [Documentation]    Vérifie que l'URL de l'image de profil saisie dans les paramètres est enregistrée.
    [Étiquette]    smoke    cas-mise-a-jour-utilisateur-nominal-01
    Étant Donné Que Je Suis Connecté Avec Mon Compte De Test
    Et Que J'Ouvre La Page De Paramètres
    Lorsque Je Mets À Jour L'image De Profil
    Alors L'Image De Profil Est Enregistrée

Un Utilisateur Peut Mettre À Jour Son Nom D'utilisateur
    [Documentation]    Vérifie que le nouveau nom d'utilisateur est enregistré et affiché sur le profil.
    [Étiquette]    cas-mise-a-jour-utilisateur-nominal-02
    Étant Donné Que Je Suis Connecté Avec Mon Compte De Test
    Et Que J'Ouvre La Page De Paramètres
    Lorsque Je Mets À Jour Le Nom D'utilisateur
    Alors Le Nom D'utilisateur Est Enregistré

Un Utilisateur Peut Mettre À Jour Sa Biographie
    [Documentation]    Vérifie que la nouvelle biographie saisie dans les paramètres est enregistrée.
    [Étiquette]    cas-mise-a-jour-utilisateur-nominal-03
    Étant Donné Que Je Suis Connecté Avec Mon Compte De Test
    Et Que J'Ouvre La Page De Paramètres
    Lorsque Je Mets À Jour La Biographie
    Alors La Biographie Est Enregistrée

Un Utilisateur Peut Mettre À Jour Son Adresse E-Mail
    [Documentation]    Vérifie que la nouvelle adresse e-mail saisie dans les paramètres est enregistrée.
    [Étiquette]    cas-mise-a-jour-utilisateur-nominal-04
    Étant Donné Que Je Suis Connecté Avec Mon Compte De Test
    Et Que J'Ouvre La Page De Paramètres
    Lorsque Je Mets À Jour L'adresse E-Mail
    Alors L'Adresse E-Mail Est Enregistrée

Un Utilisateur Peut Mettre À Jour Son Mot De Passe
    [Documentation]    Vérifie que le nouveau mot de passe permet de se reconnecter après déconnexion.
    [Étiquette]    cas-mise-a-jour-utilisateur-nominal-05
    Étant Donné Que Je Suis Connecté Avec Mon Compte De Test
    Et Que J'Ouvre La Page De Paramètres
    Lorsque Je Mets À Jour Le Mot De Passe
    Alors Le Nouveau Mot De Passe Permet De Se Connecter


*** Mots-Clés ***
Je Suis Connecté Avec Mon Compte De Test
    [Documentation]    Ouvre une session navigateur et connecte le compte préparé via l'API.
    Ouvrir La Page De Connexion
    Remplir Le Formulaire De Connexion    ${UTILISATEUR_TEST}
    Soumettre Le Formulaire De Connexion
    Mon Nom D'utilisateur Est Visible Dans L'en-tête

J'Ouvre La Page De Paramètres
    [Documentation]    Accède à la page des paramètres depuis la session navigateur courante.
    Accéder À La Page De Paramètres

Je Mets À Jour L'image De Profil
    [Documentation]    Saisit la nouvelle image de profil et soumet le formulaire.
    Saisir L'image De Profil    ${NOUVELLES_VALEURS}[image]
    Soumettre Le Formulaire De Paramètres

L'Image De Profil Est Enregistrée
    [Documentation]    Vérifie que la nouvelle image de profil est persistée après rechargement.
    Vérifier L'image De Profil    ${NOUVELLES_VALEURS}[image]

Je Mets À Jour Le Nom D'utilisateur
    [Documentation]    Saisit le nouveau nom d'utilisateur, soumet le formulaire et vérifie la redirection.
    Saisir Le Nom D'utilisateur    ${NOUVELLES_VALEURS}[username]
    Soumettre Le Formulaire De Paramètres
    Vérifier La Redirection Vers Le Profil    ${NOUVELLES_VALEURS}[username]

Le Nom D'utilisateur Est Enregistré
    [Documentation]    Vérifie que le nouveau nom d'utilisateur est persisté après rechargement.
    Vérifier Le Nom D'utilisateur    ${NOUVELLES_VALEURS}[username]

Je Mets À Jour La Biographie
    [Documentation]    Saisit la nouvelle biographie et soumet le formulaire.
    Saisir La Biographie    ${NOUVELLES_VALEURS}[bio]
    Soumettre Le Formulaire De Paramètres

La Biographie Est Enregistrée
    [Documentation]    Vérifie que la nouvelle biographie est persistée après rechargement.
    Vérifier La Biographie    ${NOUVELLES_VALEURS}[bio]

Je Mets À Jour L'adresse E-Mail
    [Documentation]    Saisit la nouvelle adresse e-mail et soumet le formulaire.
    Saisir L'adresse E-Mail    ${NOUVELLES_VALEURS}[email]
    Soumettre Le Formulaire De Paramètres

L'Adresse E-Mail Est Enregistrée
    [Documentation]    Vérifie que la nouvelle adresse e-mail est persistée après rechargement.
    Vérifier L'adresse E-Mail    ${NOUVELLES_VALEURS}[email]

Je Mets À Jour Le Mot De Passe
    [Documentation]    Saisit le nouveau mot de passe et soumet le formulaire.
    Saisir Le Nouveau Mot De Passe    ${NOUVELLES_VALEURS}[password]
    Soumettre Le Formulaire De Paramètres

Le Nouveau Mot De Passe Permet De Se Connecter
    [Documentation]    Déconnecte l'utilisateur puis vérifie la connexion avec le nouveau mot de passe.
    Se Déconnecter Depuis La Page De Paramètres
    Go To    ${FRONT_URL}${CHEMIN_CONNEXION}
    &{compte_mis_a_jour}=    Copy Dictionary    ${UTILISATEUR_TEST}
    Set To Dictionary    ${compte_mis_a_jour}    password=${NOUVELLES_VALEURS}[password]
    Remplir Le Formulaire De Connexion    ${compte_mis_a_jour}
    Soumettre Le Formulaire De Connexion
    Mon Nom D'utilisateur Est Visible Dans L'en-tête

Nettoyer La Session Navigateur Et API
    [Documentation]    Ferme le navigateur et supprime la session HTTP utilisée pour la préparation.
    Fermer Le Navigateur
    Delete All Sessions
