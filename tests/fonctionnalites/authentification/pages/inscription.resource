Language: French

*** Paramètres ***
Documentation    Page d'inscription (Sign up) de l'application RealWorld.

Ressource        ../../../communs/mots_cles/e2e_commun.resource


*** Variables ***
${CHEMIN_INSCRIPTION}        /register
${TITRE_INSCRIPTION}         Sign up
${TITRE_PAGE_INSCRIPTION}    role=heading[name="Sign up"i]
${CHAMP_NOM_UTILISATEUR}     role=textbox[name="Username"i]
${CHAMP_E_MAIL}              role=textbox[name="Email"i]
${CHAMP_MOT_DE_PASSE}        role=textbox[name="Password"i]
${BOUTON_INSCRIPTION}        role=button[name="Sign up"i]


*** Mots-Clés ***
Ouvrir La Page D'inscription
    [Documentation]    Ouvre une session navigateur avant d'accéder à la page d'inscription et vérifie son titre.
    Ouvrir Une Session Navigateur
    Go To    ${FRONT_URL}${CHEMIN_INSCRIPTION}
    Get Text    ${TITRE_PAGE_INSCRIPTION}    ==    ${TITRE_INSCRIPTION}

Remplir Le Formulaire D'inscription
    [Documentation]    Saisit les identifiants dans le formulaire d'inscription.
    [Arguments]    ${utilisateur}
    Fill Text    ${CHAMP_NOM_UTILISATEUR}    ${utilisateur}[username]
    Fill Text    ${CHAMP_E_MAIL}    ${utilisateur}[email]
    Fill Text    ${CHAMP_MOT_DE_PASSE}    ${utilisateur}[password]

Soumettre Le Formulaire D'inscription
    [Documentation]    Valide le formulaire d'inscription via le bouton « Sign up ».
    Click    ${BOUTON_INSCRIPTION}
