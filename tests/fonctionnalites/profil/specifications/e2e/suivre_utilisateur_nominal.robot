Language: French

*** Paramètres ***
Documentation            Cas de test nominal E2E d'abonnement à un utilisateur (Follow).

Ressource                ../../../../communs/mots_cles/e2e_commun.resource
Ressource                ../../../../communs/composants/en_tete.resource
Ressource                ../../../authentification/pages/connexion.resource
Ressource                ../../mots_cles/profil_mots_cles.resource
Ressource                ../../pages/profil_page.resource

Mise En Place De Test    Préparer Deux Comptes Pour Le Suivi
Démontage De Test        Nettoyer Le Suivi Et Le Navigateur

Étiquette De Test        happy    exigence-follow-user


*** Cas De Test ***
Un Utilisateur Connecté Peut S'Abonner À Un Autre Compte
    [Documentation]    Vérifie qu'un utilisateur connecté peut s'abonner à un autre compte
    ...    et que l'abonnement persiste après rechargement de la page.
    [Étiquette]    smoke    cas-follow-user-nominal-01
    Étant Donné Que Je Dispose De Deux Comptes Distincts
    Et Que J'Ouvre La Page De Connexion
    Lorsque Je Me Connecte Avec Le Compte Qui S'Abonne
    Et Que J'Ouvre La Page Du Compte À Suivre
    Et Le Bouton S'Abonner Est Visible
    Et Que Je Clique Sur Le Bouton S'Abonner
    Alors Le Bouton Désabonné Est Visible
    Et Je Recharge La Page Du Compte À Suivre
    Et Le Bouton Désabonné Est Visible


*** Mots-Clés ***
Je Me Connecte Avec Le Compte Qui S'Abonne
    [Documentation]    Saisit les identifiants du compte qui s'abonne et soumet le formulaire de connexion.
    Remplir Le Formulaire De Connexion    ${UTILISATEUR_TEST}
    Soumettre Le Formulaire De Connexion
    Mon Nom D'utilisateur Est Visible Dans L'en-tête

Nettoyer Le Suivi Et Le Navigateur
    [Documentation]    Retire le lien d'abonnement par meilleur effort, ferme la session HTTP et le navigateur.
    Nettoyer Le Suivi Et La Session API
    Fermer Le Navigateur
