Language: French

*** Paramètres ***
Documentation    Page de connexion (Sign in) de l'application RealWorld.

Ressource        ../../../communs/mots_cles/e2e_commun.resource


*** Variables ***
${CHEMIN_CONNEXION}        /login
${TITRE_CONNEXION}         Sign in
${TITRE_PAGE_CONNEXION}    role=heading[name="Sign in"i]
${CHAMP_E_MAIL}            role=textbox[name="Email"i]
${CHAMP_MOT_DE_PASSE}      role=textbox[name="Password"i]
${BOUTON_CONNEXION}        role=button[name="Sign in"i]


*** Mots-Clés ***
Ouvrir La Page De Connexion
    [Documentation]    Ouvre une session navigateur avant d'accéder à la page de connexion et vérifie son titre.
    Ouvrir Une Session Navigateur
    Go To    ${FRONT_URL}${CHEMIN_CONNEXION}
    Get Text    ${TITRE_PAGE_CONNEXION}    ==    ${TITRE_CONNEXION}

Remplir Le Formulaire De Connexion
    [Documentation]    Saisit les identifiants dans le formulaire de connexion.
    [Arguments]    ${utilisateur}
    Fill Text    ${CHAMP_E_MAIL}    ${utilisateur}[email]
    Fill Text    ${CHAMP_MOT_DE_PASSE}    ${utilisateur}[password]

Soumettre Le Formulaire De Connexion
    [Documentation]    Valide le formulaire de connexion via le bouton « Sign in ».
    Click    ${BOUTON_CONNEXION}

J'Ouvre La Page De Connexion
    [Documentation]    Ouvre la page de connexion de l'application.
    Ouvrir La Page De Connexion
