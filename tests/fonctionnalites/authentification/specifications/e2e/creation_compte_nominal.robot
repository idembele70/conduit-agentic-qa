Language: French

*** Paramètres ***
Documentation        Cas de test nominal E2E de création de compte via l'interface d'inscription.

Ressource            ../../../../communs/mots_cles/e2e_commun.resource
Ressource            ../../donnees/utilisateur.resource
Ressource            ../../../../communs/composants/en_tete.resource
Ressource            ../../pages/inscription.resource

Démontage De Test    Fermer Le Navigateur

Étiquette De Test    e2e    happy    exigence-creation-compte


*** Variables ***
${UTILISATEUR_TEST}    ${None}


*** Cas De Test ***
Un Nouvel Utilisateur Peut Créer Son Compte Depuis La Page D'inscription
    [Documentation]    Vérifie qu'un nouvel utilisateur peut créer son compte via le formulaire d'inscription
    ...    et qu'il est authentifié sur la page d'accueil avec son nom d'utilisateur visible.
    [Étiquette]    smoke    cas-creation-compte-nominal-01
    Étant Donné Que Je Dispose D'un Utilisateur De Test Unique
    Et Que J'Ouvre La Page D'inscription
    Lorsque Je Remplis Le Formulaire D'inscription Avec Cet Utilisateur
    Et Que Je Soumets Le Formulaire D'inscription
    Alors Mon Nom D'utilisateur Est Visible Dans L'en-tête
    Et Le Lien D'inscription N'Est Plus Visible Dans L'en-tête
    Et Je Suis Redirigé Vers La Page D'accueil


*** Mots-Clés ***
Je Dispose D'un Utilisateur De Test Unique
    [Documentation]    Génère un utilisateur de test unique pour l'inscription.
    &{utilisateur}=    Générer Un Utilisateur De Test
    VAR    ${UTILISATEUR_TEST}=    &{utilisateur}    scope=SUITE

J'Ouvre La Page D'inscription
    [Documentation]    Ouvre la page d'inscription de l'application.
    Ouvrir La Page D'inscription

Je Remplis Le Formulaire D'inscription Avec Cet Utilisateur
    [Documentation]    Saisit les identifiants du nouvel utilisateur dans le formulaire d'inscription.
    Remplir Le Formulaire D'inscription    ${UTILISATEUR_TEST}

Je Soumets Le Formulaire D'inscription
    [Documentation]    Valide le formulaire d'inscription.
    Soumettre Le Formulaire D'inscription

Je Suis Redirigé Vers La Page D'accueil
    [Documentation]    Vérifie que la création du compte redirige vers la page d'accueil.
    Get Url    ==    ${FRONT_URL}/

Mon Nom D'utilisateur Est Visible Dans L'en-tête
    [Documentation]    Vérifie que l'en-tête affiche le nom d'utilisateur du compte créé.
    Le Nom D'utilisateur Connecté Est Visible Dans L'en-tête    ${UTILISATEUR_TEST}[username]
