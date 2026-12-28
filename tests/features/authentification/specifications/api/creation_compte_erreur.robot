Language: French

*** Paramètres ***
Documentation            Cas de test négatifs du endpoint de création de compte (POST /api/users) :
...                      rejet d'un nom d'utilisateur ou d'une adresse e-mail déjà utilisé.
...                      Attendu selon la spec : 409 Conflict avec « has already been taken ».

Ressource                ../../../../config/api_config.resource
Ressource                ../../factories/utilisateur.resource

Mise En Place De Test    Préparer Le Compte De Référence

Étiquette De Test        regression    negative    regression-detectee    exigence-creation-compte-erreur


*** Variables ***
${CHEMIN_SCHEMA_ERREUR}    ${CURDIR}/../../schemas/erreur.json
${COMPTE_RÉFÉRENCE}        ${None}
${RÉPONSE_ERREUR}          ${None}
${CHAMP_EN_DOUBLON}        ${None}


*** Cas De Test ***
Une Inscription Avec Un Nom D'Utilisateur Déjà Utilisé Est Refusée
    [Documentation]    Une inscription avec un nom d'utilisateur déjà pris et une adresse e-mail
    ...    inédite doit être rejetée avec 409 Conflict et une erreur sur username.
    [Étiquette]    cas-creation-compte-erreur-username-01
    Étant Donné Que Je Dispose D'un Compte De Référence Enregistré
    Quand Je Tente De Créer Un Compte Avec Le Nom D'Utilisateur Du Compte De Référence
    Alors La Réponse A Le Statut 409
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Erreur De La Spec
    Et La Réponse Contient L'Erreur De Doublon Sur Le Champ En Conflit
    Et La Réponse Ne Contient Que La Clé Errors
    Et L'Objet Errors Ne Contient Que Le Champ En Conflit

Une Inscription Avec Une Adresse E-Mail Déjà Utilisée Est Refusée
    [Documentation]    Une inscription avec une adresse e-mail déjà prise et un nom d'utilisateur
    ...    inédit doit être rejetée avec 409 Conflict et une erreur sur email.
    [Étiquette]    cas-creation-compte-erreur-email-02
    Étant Donné Que Je Dispose D'un Compte De Référence Enregistré
    Quand Je Tente De Créer Un Compte Avec L'Adresse E-Mail Du Compte De Référence
    Alors La Réponse A Le Statut 409
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Erreur De La Spec
    Et La Réponse Contient L'Erreur De Doublon Sur Le Champ En Conflit
    Et La Réponse Ne Contient Que La Clé Errors
    Et L'Objet Errors Ne Contient Que Le Champ En Conflit


*** Mots-Clés ***
Préparer Le Compte De Référence
    [Documentation]    Crée un compte unique via POST /api/users et conserve ses identifiants pour le test.
    &{compte}=    Générer Un Utilisateur Unique
    VAR    ${COMPTE_RÉFÉRENCE}=    &{compte}    scope=SUITE
    Create Session    api    ${API_URL}
    VAR    &{corps_inscription}=    user=${COMPTE_RÉFÉRENCE}
    ${réponse}=    POST On Session    api    /users    json=${corps_inscription}    expected_status=any
    Should Be Equal As Integers    ${réponse.status_code}    201

Générer Un Utilisateur Unique
    [Documentation]    Génère un utilisateur de test avec un suffixe numérique unique pour éviter tout doublon.
    &{utilisateur}=    Générer Un Utilisateur De Test
    ${aléa}=    Generate Random String    10    [NUMBERS]
    VAR    ${identifiant}=    ${utilisateur}[username]_${aléa}
    ${adresse_e_mail}=    Replace String    ${utilisateur}[email]    @    _${aléa}@
    VAR    &{compte}=    username=${identifiant}
    ...    email=${adresse_e_mail}
    ...    password=${utilisateur}[password]
    RETURN    &{compte}

Je Dispose D'un Compte De Référence Enregistré
    [Documentation]    Vérifie que le compte de référence créé en mise en place est disponible.
    Should Not Be Equal    ${COMPTE_RÉFÉRENCE}[email]    ${EMPTY}

Je Tente De Créer Un Compte Avec Le Nom D'Utilisateur Du Compte De Référence
    [Documentation]    Envoie une inscription avec le username du compte de référence et un e-mail inédit.
    Envoyer L'Inscription Avec Le Champ En Doublon    username

Je Tente De Créer Un Compte Avec L'Adresse E-Mail Du Compte De Référence
    [Documentation]    Envoie une inscription avec l'e-mail du compte de référence et un username inédit.
    Envoyer L'Inscription Avec Le Champ En Doublon    email

Envoyer L'Inscription Avec Le Champ En Doublon
    [Documentation]    Construit un corps POST /api/users avec un seul champ en doublon et envoie la requête.
    [Arguments]    ${champ}
    &{compte}=    Générer Un Utilisateur Unique
    IF    '${champ}' == 'username'
        VAR    &{corps_utilisateur}=    username=${COMPTE_RÉFÉRENCE}[username]
        ...    email=${compte}[email]
        ...    password=${COMPTE_RÉFÉRENCE}[password]
    ELSE
        VAR    &{corps_utilisateur}=    username=${compte}[username]
        ...    email=${COMPTE_RÉFÉRENCE}[email]
        ...    password=${COMPTE_RÉFÉRENCE}[password]
    END
    VAR    &{corps_requete}=    user=${corps_utilisateur}
    ${réponse}=    POST On Session    api    /users    json=${corps_requete}    expected_status=any
    VAR    ${RÉPONSE_ERREUR}=    ${réponse}    scope=SUITE
    VAR    ${CHAMP_EN_DOUBLON}=    ${champ}    scope=SUITE

La Réponse A Le Statut 409
    [Documentation]    Vérifie que le code de statut HTTP est 409 Conflict.
    Should Be Equal As Integers    ${RÉPONSE_ERREUR.status_code}    409

Le Type De Contenu De La Réponse Est Application/Json
    [Documentation]    Vérifie que l'en-tête Content-Type est application/json.
    ${content_type}=    Get From Dictionary    ${RÉPONSE_ERREUR.headers}    Content-Type
    Should Contain    ${content_type}    application/json

La Réponse Respecte Le Schéma Erreur De La Spec
    [Documentation]    Valide que le corps JSON correspond au modèle GenericErrorModel de la spec.
    Validate Json By Schema File    ${RÉPONSE_ERREUR.json()}    ${CHEMIN_SCHEMA_ERREUR}

La Réponse Contient L'Erreur De Doublon Sur Le Champ En Conflit
    [Documentation]    Vérifie le message « has already been taken » sur le champ unique en doublon.
    ${messages}=    Get Value From Json    ${RÉPONSE_ERREUR.json()}    $.errors.${CHAMP_EN_DOUBLON}
    Should Not Be Empty    ${messages}
    Should Be Equal    ${messages}[0]    has already been taken

La Réponse Ne Contient Que La Clé Errors
    [Documentation]    Vérifie que la racine du JSON ne contient que la clé errors, sans objet user ni jeton.
    ${clés_racine}=    Get Dictionary Keys    ${RÉPONSE_ERREUR.json()}
    Length Should Be    ${clés_racine}    1
    Should Be Equal    ${clés_racine}[0]    errors

L'Objet Errors Ne Contient Que Le Champ En Conflit
    [Documentation]    Vérifie que errors ne contient que la clé du champ en doublon.
    ${erreurs}=    Get Value From Json    ${RÉPONSE_ERREUR.json()}    $.errors
    ${clés_erreurs}=    Get Dictionary Keys    ${erreurs}[0]
    Length Should Be    ${clés_erreurs}    1
    Should Be Equal    ${clés_erreurs}[0]    ${CHAMP_EN_DOUBLON}
