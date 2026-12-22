Language: French
*** Paramètres ***
Library    String
Library    DateTime

*** Variables ***
${PREFIXE_IDENTIFIANT}    qa_1710_

*** Mots-clés ***
Générer Un Utilisateur De Test
    [Documentation]    Génère un utilisateur de test avec des identifiants uniques (préfixe qa_1710_ + horodatage + aléa).
    ${horodatage}=    Get Current Date    result_format=%Y%m%d%H%M%S
    ${alea}=    Evaluate    random.randint(10000, 99999)    modules=random
    ${identifiant_unique}=    Set Variable    ${PREFIXE_IDENTIFIANT}${horodatage}${alea}
    ${nom_utilisateur}=    Set Variable    qa_1710_${identifiant_unique}
    ${email}=    Set Variable    ${identifiant_unique}@test.local
    ${mot_de_passe}=    Set Variable    MotDePasseTest123!
    &{utilisateur}=    Create Dictionary    username=${nom_utilisateur}    email=${email}    password=${mot_de_passe}
    RETURN    &{utilisateur}