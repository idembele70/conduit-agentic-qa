Language: French

*** Paramètres ***
Bibliothèque    DateTime


*** Variables ***
${PREFIXE_IDENTIFIANT}    qa_1710_
${DOMAINE_E_MAIL_TEST}    invalid.invalid


*** Mots-clés ***
Générer Un Utilisateur De Test
    [Documentation]    Génère un utilisateur de test avec un identifiant unique (préfixe qa_1710_ + horodatage) et un e-mail au domaine invalid.invalid.
    ${horodatage}=    Get Current Date    result_format=%Y%m%d%H%M%S
    ${identifiant_unique}=    Set Variable    ${PREFIXE_IDENTIFIANT}${horodatage}
    ${nom_utilisateur}=    Set Variable    ${identifiant_unique}
    ${adresse_e_mail}=    Set Variable    ${identifiant_unique}@${DOMAINE_E_MAIL_TEST}
    ${mot_de_passe}=    Set Variable    MotDePasseTest123!
    &{utilisateur}=    Create Dictionary
    ...    username=${nom_utilisateur}
    ...    email=${adresse_e_mail}
    ...    password=${mot_de_passe}
    RETURN    &{utilisateur}
