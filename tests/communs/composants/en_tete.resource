Language: French

*** Paramètres ***
Documentation    Éléments partagés de l'en-tête de navigation de l'application RealWorld.

Ressource        ../mots_cles/e2e_commun.resource


*** Variables ***
${LIEN_INSCRIPTION}    role=link[name="Sign up"i]


*** Mots-Clés ***
Le Nom D'utilisateur Connecté Est Visible Dans L'en-tête
    [Documentation]    Vérifie que l'en-tête affiche un lien de profil portant le nom d'utilisateur connecté.
    [Arguments]    ${nom_utilisateur}
    VAR    ${lien_profil}    role=link[name="${nom_utilisateur}"i]
    Get Text    ${lien_profil}    ==    ${nom_utilisateur}

Le Lien D'inscription N'Est Plus Visible Dans L'en-tête
    [Documentation]    Vérifie que le lien « Sign up » a disparu de l'en-tête une fois le compte créé.
    Wait For Elements State    ${LIEN_INSCRIPTION}    hidden
