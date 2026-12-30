Language: French

*** Paramètres ***
Documentation    Cette ressource fournit des mots-clés pour la génération de données d'utilisateurs de test.

Ressource        ../../../config/commun.resource


*** Variables ***
${PREFIXE_IDENTIFIANT}    qa_1710_
${DOMAINE_E_MAIL_TEST}    invalid.invalid
${UTILISATEUR_TEST}       ${None}


*** Mots-Clés ***
Je Dispose D'un Utilisateur De Test Unique
    [Documentation]    Génère un utilisateur de test unique et le conserve pour la suite.
    &{utilisateur}    Générer Un Utilisateur De Test
    VAR    ${UTILISATEUR_TEST}    &{utilisateur}    scope=SUITE

Générer Un Utilisateur De Test
    [Documentation]    Génère un utilisateur de test avec un identifiant unique
    ...    (préfixe qa_1710_ + horodatage + aléa) et un e-mail au domaine invalid.invalid.
    ${identifiant_unique}    Générer Une Valeur Unique    ${PREFIXE_IDENTIFIANT}
    VAR    ${nom_utilisateur}    ${identifiant_unique}
    VAR    ${adresse_e_mail}    ${identifiant_unique}@${DOMAINE_E_MAIL_TEST}
    VAR    ${mot_de_passe}    MotDePasseTest123!
    VAR    &{utilisateur}    username=${nom_utilisateur}
    ...    email=${adresse_e_mail}
    ...    password=${mot_de_passe}
    RETURN    ${utilisateur}

Générer Une Valeur Unique
    [Documentation]    Génère une valeur de test préfixée et suffixée d'un horodatage et d'un aléa numérique.
    [Arguments]    ${préfixe}
    ${horodatage}    Get Current Date    result_format=%Y%m%d%H%M%S
    ${aléa}    Generate Random String    8    [NUMBERS]
    RETURN    ${préfixe}${horodatage}${aléa}
