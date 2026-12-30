Language: French

*** Paramètres ***
Documentation        Cas de test négatifs E2E de création de compte via l'interface d'inscription :
...                  champs obligatoires vides et adresse e-mail sans « @ ».

Ressource            ../../../../communs/mots_cles/e2e_commun.resource
Ressource            ../../donnees/utilisateur.resource
Ressource            ../../../../communs/composants/en_tete.resource
Ressource            ../../pages/inscription.resource

Démontage De Test    Fermer Le Navigateur

Étiquette De Test    negative    exigence-creation-compte-erreur


*** Cas De Test ***
Un Utilisateur Ne Peut Pas S'inscrire Avec Un Nom D'utilisateur Vide
    [Documentation]    Un nom d'utilisateur vide empêche la soumission du formulaire d'inscription.
    [Étiquette]    cas-creation-compte-erreur-01
    Étant Donné Que Je Dispose D'un Utilisateur De Test Unique
    Et Que J'Ouvre La Page D'inscription
    Lorsque Je Remplis Le Formulaire D'inscription Sans Nom D'utilisateur
    Alors Le Bouton D'inscription Est Désactivé
    Et Aucun Message D'erreur N'Est Affiché
    Et Je Reste Sur La Page D'inscription
    Et Le Lien D'inscription Est Visible Dans L'en-tête

Un Utilisateur Ne Peut Pas S'inscrire Avec Une Adresse E-Mail Vide
    [Documentation]    Une adresse e-mail vide empêche la soumission du formulaire d'inscription.
    [Étiquette]    cas-creation-compte-erreur-02
    Étant Donné Que Je Dispose D'un Utilisateur De Test Unique
    Et Que J'Ouvre La Page D'inscription
    Lorsque Je Remplis Le Formulaire D'inscription Sans Adresse E-Mail
    Alors Le Bouton D'inscription Est Désactivé
    Et Aucun Message D'erreur N'Est Affiché
    Et Je Reste Sur La Page D'inscription
    Et Le Lien D'inscription Est Visible Dans L'en-tête

Un Utilisateur Ne Peut Pas S'inscrire Avec Un Mot De Passe Vide
    [Documentation]    Un mot de passe vide empêche la soumission du formulaire d'inscription.
    [Étiquette]    cas-creation-compte-erreur-03
    Étant Donné Que Je Dispose D'un Utilisateur De Test Unique
    Et Que J'Ouvre La Page D'inscription
    Lorsque Je Remplis Le Formulaire D'inscription Sans Mot De Passe
    Alors Le Bouton D'inscription Est Désactivé
    Et Aucun Message D'erreur N'Est Affiché
    Et Je Reste Sur La Page D'inscription
    Et Le Lien D'inscription Est Visible Dans L'en-tête

Une Inscription Avec Une Adresse E-Mail Sans Arobase Est Refusée
    [Documentation]    Une adresse e-mail sans « @ » est soumise au serveur, qui renvoie
    ...    « email is invalid » affiché dans le formulaire sans authentification ni redirection.
    [Étiquette]    cas-creation-compte-erreur-04
    Étant Donné Que Je Dispose D'un Utilisateur De Test Unique
    Et Que J'Ouvre La Page D'inscription
    Lorsque Je Soumets Le Formulaire D'inscription Avec Une Adresse E-Mail Sans Arobase
    Alors Le Message D'erreur Sur L'e-mail Invalide Est Affiché
    Et Je Reste Sur La Page D'inscription
    Et Le Lien D'inscription Est Visible Dans L'en-tête


*** Mots-Clés ***
Je Remplis Le Formulaire D'inscription Sans Nom D'utilisateur
    [Documentation]    Laisse le nom d'utilisateur vide avec un e-mail et un mot de passe valides.
    Remplir Le Formulaire D'inscription Avec    ${EMPTY}    ${UTILISATEUR_TEST}[email]    ${UTILISATEUR_TEST}[password]

Je Remplis Le Formulaire D'inscription Sans Adresse E-Mail
    [Documentation]    Laisse l'adresse e-mail vide avec un nom d'utilisateur et un mot de passe valides.
    Remplir Le Formulaire D'inscription Avec
    ...    ${UTILISATEUR_TEST}[username]
    ...    ${EMPTY}
    ...    ${UTILISATEUR_TEST}[password]

Je Remplis Le Formulaire D'inscription Sans Mot De Passe
    [Documentation]    Laisse le mot de passe vide avec un nom d'utilisateur et une adresse e-mail valides.
    Remplir Le Formulaire D'inscription Avec    ${UTILISATEUR_TEST}[username]    ${UTILISATEUR_TEST}[email]    ${EMPTY}

Je Soumets Le Formulaire D'inscription Avec Une Adresse E-Mail Sans Arobase
    [Documentation]    Saisit une adresse e-mail sans « @ » et soumet le formulaire d'inscription.
    VAR    ${adresse_e_mail_invalide}=    ${UTILISATEUR_TEST}[username]_invalid.invalid
    Remplir Le Formulaire D'inscription Avec
    ...    ${UTILISATEUR_TEST}[username]
    ...    ${adresse_e_mail_invalide}
    ...    ${UTILISATEUR_TEST}[password]
    Soumettre Le Formulaire D'inscription

Le Message D'erreur Sur L'e-mail Invalide Est Affiché
    [Documentation]    Vérifie que le serveur rejette l'e-mail mal formé avec le message « email is invalid ».
    Le Message D'erreur Du Formulaire Est    email is invalid

Je Reste Sur La Page D'inscription
    [Documentation]    Vérifie que le refus d'inscription conserve l'utilisateur sur la page d'inscription.
    Get Url    ==    ${FRONT_URL}${CHEMIN_INSCRIPTION}

Le Lien D'inscription Est Visible Dans L'en-tête
    [Documentation]    Vérifie que le lien « Sign up » reste visible dans l'en-tête,
    ...    signifiant que l'utilisateur n'est pas authentifié.
    Wait For Elements State    ${LIEN_INSCRIPTION}    visible
