Language: French

*** Paramètres ***
Documentation             Cas de test nominal E2E de connexion via l'interface de connexion.

Ressource                 ../../../../communs/mots_cles/e2e_commun.resource
Ressource                 ../../../../communs/composants/en_tete.resource
Ressource                 ../../pages/connexion.resource
Ressource                 ../../mots_cles/connexion_mots_cles.resource

Mise En Place De Suite    Préparer Le Compte De Connexion
Démontage De Suite        Nettoyer La Session API
Démontage De Test         Fermer Le Navigateur

Étiquette De Test         e2e    happy    exigence-connexion


*** Variables ***
${UTILISATEUR_TEST}    ${None}


*** Cas De Test ***
Un Utilisateur Enregistré Peut Se Connecter Depuis La Page De Connexion
    [Documentation]    Vérifie qu'un utilisateur enregistré peut se connecter via le formulaire
    ...    de connexion et qu'il est authentifié sur la page d'accueil avec son nom d'utilisateur visible.
    [Étiquette]    smoke    cas-connexion-nominal-01
    Étant Donné Que Je Dispose D'Un Compte De Test Enregistré
    Et Que J'Ouvre La Page De Connexion
    Lorsque Je Remplis Le Formulaire De Connexion Avec Cet Utilisateur
    Et Que Je Soumets Le Formulaire De Connexion
    Alors Mon Nom D'utilisateur Est Visible Dans L'en-tête
    Et Le Lien D'inscription N'Est Plus Visible Dans L'en-tête
    Et Je Suis Redirigé Vers La Page D'accueil


*** Mots-Clés ***
J'Ouvre La Page De Connexion
    [Documentation]    Ouvre la page de connexion de l'application.
    Ouvrir La Page De Connexion

Je Remplis Le Formulaire De Connexion Avec Cet Utilisateur
    [Documentation]    Saisit les identifiants de l'utilisateur dans le formulaire de connexion.
    Remplir Le Formulaire De Connexion    ${UTILISATEUR_TEST}

Je Soumets Le Formulaire De Connexion
    [Documentation]    Valide le formulaire de connexion.
    Soumettre Le Formulaire De Connexion

Je Suis Redirigé Vers La Page D'accueil
    [Documentation]    Vérifie que la connexion redirige vers la page d'accueil.
    Get Url    ==    ${FRONT_URL}/

Mon Nom D'utilisateur Est Visible Dans L'en-tête
    [Documentation]    Vérifie que l'en-tête affiche le nom d'utilisateur du compte connecté.
    Le Nom D'utilisateur Connecté Est Visible Dans L'en-tête    ${UTILISATEUR_TEST}[username]
