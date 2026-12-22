Language: French
*** Paramètres ***
Library    OperatingSystem
Library    String
Library    Collections
Library    DateTime
Library    RequestsLibrary
Library    JSONLibrary

*** Variables ***
${API_URL}        https://api.realworld.show/api

*** Mots-clés ***
Préparer La Configuration De L'Environnement
    [Documentation]    Charge le fichier .env s'il existe puis fournit l'URL de l'API par défaut.
    ${fichier_env}=    Run Keyword And Return Status    File Should Exist    ${CURDIR}/../../../.env
    IF    ${fichier_env}
        Read Environment Variable From .env File    ${CURDIR}/../../../.env
    END
    ${url_api}=    Get Variable Value    ${API_URL}    https://api.realworld.show/api
    Set Suite Variable    ${API_URL}    ${url_api}

Read Environment Variable From .env File
    [Documentation]    Lit le fichier .env et définit les variables d'environnement mentionnées.
    [Arguments]    ${chemin}
    ${contenu}=    Get File    ${chemin}
    ${lignes}=    Split To Lines    ${contenu}
    FOR    ${ligne}    IN    @{lignes}
        ${est_commentaire}=    Evaluate    """${ligne}""".strip().startswith("#")
        IF    not ${est_commentaire}
            ${paires}=    Split String    ${ligne}    =    max_split=1
            IF    len(${paires}) == 2
                ${cle}=    Strip String    ${paires}[0]
                ${valeur}=    Strip String    ${paires}[1]
                Set Environment Variable    ${cle}    ${valeur}
            END
        END
    END