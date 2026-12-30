Language: French
*** Paramètres ***
Documentation    Mots-clés partagés des cas de test du endpoint de connexion (POST /api/users/login).

Ressource        ../../../communs/mots_cles/api_commun.resource
Ressource        ../donnees/utilisateur.resource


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
