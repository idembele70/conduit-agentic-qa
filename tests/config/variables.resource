*** Paramètres ***
Library    OperatingSystem
Library    String
Library    Collections
Library    DateTime
Library    RequestsLibrary
Library    JSONLibrary

*** Variables ***
${API_URL}        https://api.realworld.show/api

*** Keywords ***
Préparer La Configuration De L'Environnement
    [Documentation]    Charge le fichier .env s'il existe puis fournit l'URL de l'API par défaut.
    ${fichier_env}=    Run Keyword And Return Status    File Should Exist    ${CURDIR}/../../../.env
    IF    ${fichier_env}
        Read Environment Variable From .env File    ${CURDIR}/../../../.env
    END