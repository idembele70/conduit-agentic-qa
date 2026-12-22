*** Paramètres ***
Library    OperatingSystem
Library    String
Library    Collections
Library    RequestsLibrary
Library    JSONLibrary

*** Variables ***
${API_URL}        https://api.realworld.show/api

*** Keywords ***
Préparer La Configuration De L'Environnement
    [Documentation]    Charge le fichier .env s'il existe puis fournit l'URL de l'API par défaut.
    ${fichier_env}=    Run Keyword And Return Status    File Should Exist    ${CURDIR}/../../.env
    IF    ${fichier_env}
        Read Environment Variable From .env File    ${CURDIR}/../../.env
    END

Read Environment Variable From .env File
    [Documentation]    Lit le fichier .env et surcharge l'URL de l'API si elle y est définie.
    [Arguments]    ${chemin}
    ${contenu}=    Get File    ${chemin}
    ${lignes}=    Split To Lines    ${contenu}
    FOR    ${ligne}    IN    @{lignes}
        ${ligne_nettoyee}=    Strip String    ${ligne}
        ${est_ignorer}=    Evaluate    """${ligne_nettoyee}""" == "" or """${ligne_nettoyee}""".startswith("#")
        IF    not ${est_ignorer}
            ${paires}=    Split String    ${ligne_nettoyee}    =    1
            IF    len(${paires}) == 2
                ${cle}=    Strip String    ${paires}[0]
                ${valeur}=    Strip String    ${paires}[1]
                IF    "${cle}" == "API_URL"
                    Set Suite Variable    ${API_URL}    ${valeur}
                END
            END
        END
    END