Language: French

*** Paramètres ***
Documentation    Page des paramètres (Your Settings) de l'application RealWorld.

Ressource        ../../../communs/mots_cles/e2e_commun.resource


*** Variables ***
${CHEMIN_PARAMETRES}             /settings
${TITRE_PARAMETRES}              Your Settings
${TITRE_PAGE_PARAMETRES}         role=heading[name="Your Settings"i]
${CHAMP_IMAGE}                   role=textbox[name="URL of profile picture"i]
${CHAMP_NOM_UTILISATEUR}         role=textbox[name="Username"i]
${CHAMP_BIO}                     role=textbox[name="Short bio about you"i]
${CHAMP_E_MAIL_PARAMETRES}       role=textbox[name="Email"i]
${CHAMP_NOUVEAU_MOT_DE_PASSE}    role=textbox[name="New Password"i]
${BOUTON_MISE_A_JOUR}            role=button[name="Update Settings"i]
${BOUTON_DECONNEXION}            role=button[name="Or click here to logout."i]


*** Mots-Clés ***
Accéder À La Page De Paramètres
    [Documentation]    Ouvre la page « Your Settings » et vérifie son titre.
    Go To    ${FRONT_URL}${CHEMIN_PARAMETRES}
    Get Text    ${TITRE_PAGE_PARAMETRES}    ==    ${TITRE_PARAMETRES}

Saisir L'image De Profil
    [Documentation]    Saisit l'URL de l'image de profil dans le formulaire des paramètres.
    [Arguments]    ${image}
    Fill Text    ${CHAMP_IMAGE}    ${image}

Saisir Le Nom D'utilisateur
    [Documentation]    Saisit le nom d'utilisateur dans le formulaire des paramètres.
    [Arguments]    ${nom_utilisateur}
    Fill Text    ${CHAMP_NOM_UTILISATEUR}    ${nom_utilisateur}

Saisir La Biographie
    [Documentation]    Saisit la biographie dans le formulaire des paramètres.
    [Arguments]    ${bio}
    Fill Text    ${CHAMP_BIO}    ${bio}

Saisir L'adresse E-Mail
    [Documentation]    Saisit l'adresse e-mail dans le formulaire des paramètres.
    [Arguments]    ${adresse_e_mail}
    Fill Text    ${CHAMP_E_MAIL_PARAMETRES}    ${adresse_e_mail}

Saisir Le Nouveau Mot De Passe
    [Documentation]    Saisit le nouveau mot de passe dans le formulaire des paramètres.
    [Arguments]    ${mot_de_passe}
    Fill Text    ${CHAMP_NOUVEAU_MOT_DE_PASSE}    ${mot_de_passe}

Soumettre Le Formulaire De Paramètres
    [Documentation]    Valide le formulaire des paramètres et attend la navigation hors de la page.
    Click    ${BOUTON_MISE_A_JOUR}
    Wait For Elements State    ${BOUTON_MISE_A_JOUR}    hidden

Vérifier L'image De Profil
    [Documentation]    Recharge les paramètres et vérifie que l'URL de l'image de profil est enregistrée.
    [Arguments]    ${image_attendue}
    Accéder À La Page De Paramètres
    Get Text    ${CHAMP_IMAGE}    ==    ${image_attendue}

Vérifier Le Nom D'utilisateur
    [Documentation]    Recharge les paramètres et vérifie que le nom d'utilisateur est enregistré.
    [Arguments]    ${nom_utilisateur_attendu}
    Accéder À La Page De Paramètres
    Get Text    ${CHAMP_NOM_UTILISATEUR}    ==    ${nom_utilisateur_attendu}

Vérifier La Biographie
    [Documentation]    Recharge les paramètres et vérifie que la biographie est enregistrée.
    [Arguments]    ${bio_attendue}
    Accéder À La Page De Paramètres
    Get Text    ${CHAMP_BIO}    ==    ${bio_attendue}

Vérifier L'adresse E-Mail
    [Documentation]    Recharge les paramètres et vérifie que l'adresse e-mail est enregistrée.
    [Arguments]    ${adresse_e_mail_attendue}
    Accéder À La Page De Paramètres
    Get Text    ${CHAMP_E_MAIL_PARAMETRES}    ==    ${adresse_e_mail_attendue}

Vérifier La Redirection Vers Le Profil
    [Documentation]    Vérifie que la validation des paramètres redirige vers le profil du nom attendu.
    [Arguments]    ${nom_utilisateur_attendu}
    Get Url    ==    ${FRONT_URL}/profile/${nom_utilisateur_attendu}

Se Déconnecter Depuis La Page De Paramètres
    [Documentation]    Déconnecte l'utilisateur via le bouton de déconnexion des paramètres.
    Accéder À La Page De Paramètres
    Click    ${BOUTON_DECONNEXION}
    Get Url    ==    ${FRONT_URL}/
