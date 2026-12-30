Language: French

*** Paramètres ***
Documentation    Éléments partagés de l'en-tête de navigation de l'application RealWorld.

Ressource        ../mots_cles/e2e_commun.resource


*** Variables ***
${LIEN_INSCRIPTION}    role=link[name="Sign up"i]
${UTILISATEUR_TEST}    ${None}


*** Mots-Clés ***
Mon Nom D'utilisateur Est Visible Dans L'en-tête
    [Documentation]    Vérifie que l'en-tête affiche le nom d'utilisateur du compte connecté ou créé.
    VAR    ${lien_profil}    role=link[name="${UTILISATEUR_TEST}[username]"i]
    Get Text    ${lien_profil}    ==    ${UTILISATEUR_TEST}[username]

Le Lien D'inscription N'Est Plus Visible Dans L'en-tête
    [Documentation]    Vérifie que le lien « Sign up » a disparu de l'en-tête une fois le compte créé.
    Wait For Elements State    ${LIEN_INSCRIPTION}    hidden
