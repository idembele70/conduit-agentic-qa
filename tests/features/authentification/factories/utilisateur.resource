Language: French

*** Paramètres ***
Documentation    Cette ressource fournit des mots-clés pour la génération de données d'utilisateurs de test.
Bibliothèque    DateTime


*** Variables ***
${PREFIXE_IDENTIFIANT}    qa_1710_
${DOMAINE_E_MAIL_TEST}    invalid.invalid


*** Mots-Clés ***
Générer Un Utilisateur De Test
    [Documentation]    Génère un utilisateur de test avec un identifiant unique
    ...    (préfixe qa_1710_ + horodatage) et un e-mail au domaine invalid.invalid.
    VAR    ${horodatage}    Get Current Date    result_format=%Y%m%d%H%M%S
    VAR    ${identifiant_unique}    ${PREFIXE_IDENTIFIANT}${horodatage}
    VAR    ${nom_utilisateur}    ${identifiant_unique}
    VAR    ${adresse_e_mail}    ${identifiant_unique}@${DOMAINE_E_MAIL_TEST}
    VAR    ${mot_de_passe}    MotDePasseTest123!
    VAR    &{utilisateur}    username=${nom_utilisateur}
    ...    email=${adresse_e_mail}
    ...    password=${mot_de_passe}
    RETURN    ${utilisateur}
