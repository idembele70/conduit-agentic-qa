Language: French

*** Paramètres ***
Documentation    Page de profil (/profile/:username) de l'application RealWorld.

Ressource        ../../../communs/mots_cles/e2e_commun.resource


*** Variables ***
${CHEMIN_PROFIL}            /profile/
${UTILISATEUR_TEST}         ${None}
${COMPTE_SUIVI}             ${None}
${LIEN_MODIFIER_PROFIL}     text=Edit Profile Settings
${LIEN_MES_ARTICLES}        text=My Posts
${LIEN_ARTICLES_FAVORIS}    text=Favorited Posts


*** Mots-Clés ***
J'Ouvre Ma Page De Profil
    [Documentation]    Ouvre la page de profil du compte de test via son URL.
    Go To    ${FRONT_URL}${CHEMIN_PROFIL}${UTILISATEUR_TEST}[username]

Je Suis Sur Ma Page De Profil
    [Documentation]    Vérifie que l'URL courante correspond au profil du compte de test.
    Get Url    ==    ${FRONT_URL}${CHEMIN_PROFIL}${UTILISATEUR_TEST}[username]

Le Nom D'utilisateur De Mon Profil Est Visible
    [Documentation]    Vérifie que le nom d'utilisateur du compte est affiché en titre du profil.
    VAR    ${titre_nom_profil}    role=heading[name="${UTILISATEUR_TEST}[username]"i]
    Get Text    ${titre_nom_profil}    ==    ${UTILISATEUR_TEST}[username]

Ma Biographie Est Visible Sur Ma Page De Profil
    [Documentation]    Vérifie que la biographie du compte est affichée sur la page de profil.
    VAR    ${texte_biographie}    text=${UTILISATEUR_TEST}[bio]
    Wait For Elements State    ${texte_biographie}    visible

Les Onglets De Mon Profil Sont Visibles
    [Documentation]    Vérifie la présence du bouton de modification et des onglets prévus par la spec.
    Wait For Elements State    ${LIEN_MODIFIER_PROFIL}    visible
    Wait For Elements State    ${LIEN_MES_ARTICLES}    visible
    Wait For Elements State    ${LIEN_ARTICLES_FAVORIS}    visible

J'Ouvre La Page Du Compte À Suivre
    [Documentation]    Ouvre la page de profil du compte cible via son URL.
    Go To    ${FRONT_URL}${CHEMIN_PROFIL}${COMPTE_SUIVI}[username]

Le Bouton S'Abonner Est Visible
    [Documentation]    Vérifie que le bouton Follow du compte cible est visible.
    VAR    ${bouton_suivre}    role=button[name^="Follow ${COMPTE_SUIVI}[username]"i]
    Wait For Elements State    ${bouton_suivre}    visible

Je Clique Sur Le Bouton S'Abonner
    [Documentation]    Clique sur le bouton Follow du compte cible.
    VAR    ${bouton_suivre}    role=button[name^="Follow ${COMPTE_SUIVI}[username]"i]
    Click    ${bouton_suivre}

Le Bouton Désabonné Est Visible
    [Documentation]    Vérifie que le bouton Unfollow du compte cible est visible,
    ...    preuve UI que l'abonnement a été enregistré.
    VAR    ${bouton_desabonner}    role=button[name*="Unfollow ${COMPTE_SUIVI}[username]"i]
    Wait For Elements State    ${bouton_desabonner}    visible

Je Recharge La Page Du Compte À Suivre
    [Documentation]    Recharge la page du compte cible pour lire l'état d'abonnement depuis le serveur.
    Go To    ${FRONT_URL}${CHEMIN_PROFIL}${COMPTE_SUIVI}[username]
