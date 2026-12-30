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
${CONTENEUR_ERREURS}         app-list-errors


*** Mots-Clés ***
J'Ouvre La Page D'inscription
    [Documentation]    Ouvre la page d'inscription de l'application.
    Ouvrir La Page D'inscription

Ouvrir La Page D'inscription
    [Documentation]    Ouvre une session navigateur avant d'accéder à la page d'inscription et vérifie son titre.
    Ouvrir Une Session Navigateur
    Go To    ${FRONT_URL}${CHEMIN_INSCRIPTION}
    Get Text    ${TITRE_PAGE_INSCRIPTION}    ==    ${TITRE_INSCRIPTION}

Remplir Le Formulaire D'inscription
    [Documentation]    Saisit les identifiants dans le formulaire d'inscription.
    [Arguments]    ${utilisateur}
    Remplir Le Formulaire D'inscription Avec
    ...    ${utilisateur}[username]
    ...    ${utilisateur}[email]
    ...    ${utilisateur}[password]

Remplir Le Formulaire D'inscription Avec
    [Documentation]    Saisit explicitement le nom d'utilisateur, l'e-mail et le mot de passe dans le formulaire.
    [Arguments]    ${nom_utilisateur}    ${adresse_e_mail}    ${mot_de_passe}
    Fill Text    ${CHAMP_NOM_UTILISATEUR}    ${nom_utilisateur}
    Fill Text    ${CHAMP_E_MAIL}    ${adresse_e_mail}
    Fill Text    ${CHAMP_MOT_DE_PASSE}    ${mot_de_passe}

Soumettre Le Formulaire D'inscription
    [Documentation]    Valide le formulaire d'inscription via le bouton « Sign up ».
    Click    ${BOUTON_INSCRIPTION}

Le Bouton D'inscription Est Désactivé
    [Documentation]    Vérifie que le bouton « Sign up » est désactivé,
    ...    empêchant la soumission d'un formulaire incomplet.
    Get Element States    ${BOUTON_INSCRIPTION}    contains    disabled

Le Message D'erreur Du Formulaire Est
    [Documentation]    Vérifie que le formulaire affiche exactement le message d'erreur attendu.
    [Arguments]    ${message_attendu}
    Get Text    ${CONTENEUR_ERREURS}    ==    ${message_attendu}

Aucun Message D'erreur N'Est Affiché
    [Documentation]    Vérifie qu'aucun message d'erreur n'est affiché par le formulaire.
    Get Text    ${CONTENEUR_ERREURS}    ==    ${EMPTY}
