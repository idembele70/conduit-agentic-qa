Language: French
*** Paramètres ***
Documentation    Mots-clés partagés des cas de test du endpoint de connexion (POST /api/users/login).

Ressource        ../../../communs/mots_cles/api_commun.resource


*** Mots-Clés ***
Préparer Le Compte De Connexion
    [Documentation]    Enregistre un compte de test unique via l'API et garde ses identifiants pour le test.
    Enregistrer Un Compte Et Récupérer Son Jeton

Je Dispose D'Un Compte De Test Enregistré
    [Documentation]    Vérifie que le compte de test enregistré lors de la mise en place est disponible.
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}
