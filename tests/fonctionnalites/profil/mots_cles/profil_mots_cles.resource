Language: French

*** Paramètres ***
Documentation    Mots-clés partagés des suites de la fonctionnalité profil.

Ressource        ../../../communs/mots_cles/api_commun.resource


*** Variables ***
${IMAGE_PROFIL_TEST}    https://i.stack.imgur.com/xHWG8.jpg


*** Mots-Clés ***
Préparer Le Compte Et Le Profil De Test
    [Documentation]    Enregistre un compte de test unique via l'API, lui assigne une biographie
    ...    et une image via PUT /api/user, puis conserve le compte et le jeton pour la suite.
    ${jeton}=    Enregistrer Un Compte Et Récupérer Son Jeton
    ${biographie}=    Générer Une Valeur Unique    Biographie QA qa_1710_
    Mettre À Jour Le Profil Du Compte    ${jeton}    ${biographie}
    Enregistrer Le Compte De Test Pour La Suite    ${jeton}    ${biographie}

Mettre À Jour Le Profil Du Compte
    [Documentation]    Assigne une biographie et une image au compte via PUT /api/user.
    [Arguments]    ${jeton}    ${biographie}
    VAR    &{champs_profil}=    bio=${biographie}    image=${IMAGE_PROFIL_TEST}
    VAR    &{corps_maj}=    user=${champs_profil}
    VAR    &{headers_auth}=    Authorization=Token ${jeton}
    ${réponse}=    PUT On Session
    ...    api
    ...    /user
    ...    json=${corps_maj}
    ...    headers=${headers_auth}
    ...    expected_status=any
    Should Be Equal As Integers    ${réponse.status_code}    200

Enregistrer Le Compte De Test Pour La Suite
    [Documentation]    Conserve le compte enrichi et le jeton au niveau suite.
    [Arguments]    ${jeton}    ${biographie}
    VAR    &{compte_profil}=    username=${UTILISATEUR_TEST}[username]
    ...    email=${UTILISATEUR_TEST}[email]
    ...    password=${UTILISATEUR_TEST}[password]
    ...    bio=${biographie}
    ...    image=${IMAGE_PROFIL_TEST}
    VAR    ${UTILISATEUR_TEST}=    &{compte_profil}    scope=SUITE
    VAR    ${JETON_UTILISATEUR}=    ${jeton}    scope=SUITE

Je Dispose D'un Compte Enregistré Avec Un Profil Complet
    [Documentation]    Vérifie que le compte de test avec biographie et image est disponible.
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}
    Should Not Be Empty    ${UTILISATEUR_TEST}[bio]
    Should Not Be Empty    ${UTILISATEUR_TEST}[image]
