Language: French

*** Paramètres ***
Documentation             Cas de test nominal E2E de consultation du profil (/profile/:username).

Ressource                 ../../../../communs/mots_cles/e2e_commun.resource
Ressource                 ../../../../communs/composants/en_tete.resource
Ressource                 ../../../authentification/pages/connexion.resource
Ressource                 ../../mots_cles/profil_mots_cles.resource
Ressource                 ../../pages/profil_page.resource

Mise En Place De Suite    Préparer Le Compte Et Le Profil De Test
Démontage De Suite        Nettoyer La Session API
Démontage De Test         Fermer Le Navigateur

Étiquette De Test         happy    exigence-get-profil


*** Cas De Test ***
Un Utilisateur Connecté Peut Consulter Son Profil
    [Documentation]    Vérifie qu'un utilisateur connecté peut consulter sa page de profil
    ...    et y voir son nom d'utilisateur, sa biographie et les onglets de la page.
    [Étiquette]    smoke    cas-get-profil-nominal-01
    Étant Donné Que Je Dispose D'un Compte Enregistré Avec Un Profil Complet
    Et Que J'Ouvre La Page De Connexion
    Lorsque Je Me Connecte Avec Ce Compte
    Et Que J'Ouvre Ma Page De Profil
    Alors Je Suis Sur Ma Page De Profil
    Et Le Nom D'utilisateur De Mon Profil Est Visible
    Et Ma Biographie Est Visible Sur Ma Page De Profil
    Et Les Onglets De Mon Profil Sont Visibles


*** Mots-Clés ***
Je Me Connecte Avec Ce Compte
    [Documentation]    Saisit les identifiants du compte de test et soumet le formulaire de connexion.
    Remplir Le Formulaire De Connexion    ${UTILISATEUR_TEST}
    Soumettre Le Formulaire De Connexion
    Mon Nom D'utilisateur Est Visible Dans L'en-tête
