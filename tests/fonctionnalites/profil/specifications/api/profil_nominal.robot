Language: French

*** Paramètres ***
Documentation             Cas de test nominal du endpoint de récupération d'un profil (GET /api/profiles/:username).

Ressource                 ../../../../communs/mots_cles/api_commun.resource
Ressource                 ../../mots_cles/profil_mots_cles.resource

Mise En Place De Suite    Préparer Le Compte Et Le Profil De Test
Démontage De Suite        Nettoyer La Session API

Étiquette De Test         happy    exigence-get-profil


*** Variables ***
${CHEMIN_SCHEMA_PROFIL}    ${CURDIR}/../../schemas/profil_schema.json


*** Cas De Test ***
Un Utilisateur Authentifié Peut Récupérer Le Profil D'un Compte
    [Documentation]    Un appel GET /api/profiles/:username avec un jeton valide renvoie 200
    ...    et les informations publiques du profil définies par la spec.
    [Étiquette]    smoke    cas-get-profil-nominal-01
    Étant Donné Que Je Dispose D'un Compte Enregistré Avec Un Profil Complet
    Lorsque Je Récupère Le Profil Via L'API
    Alors La Réponse A Le Statut 200
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Profil De La Spec
    Et La Réponse Est Conforme Au Modèle Profile De La Spec
    Et Le Profil Contient Les Informations Du Compte


*** Mots-Clés ***
Je Récupère Le Profil Via L'API
    [Documentation]    Envoie une requête GET /api/profiles/:username avec l'en-tête Authorization: Token.
    VAR    &{headers_auth}=    Authorization=Token ${JETON_UTILISATEUR}
    ${réponse}=    GET On Session
    ...    api
    ...    /profiles/${UTILISATEUR_TEST}[username]
    ...    headers=${headers_auth}
    ...    expected_status=any
    VAR    ${RÉPONSE_API}=    ${réponse}    scope=SUITE

La Réponse Respecte Le Schéma Profil De La Spec
    [Documentation]    Valide que la réponse JSON correspond au modèle Profile défini dans la spec.
    Validate Json By Schema File    ${RÉPONSE_API.json()}    ${CHEMIN_SCHEMA_PROFIL}

La Réponse Est Conforme Au Modèle Profile De La Spec
    [Documentation]    Vérifie que la racine ne contient que profile et que celui-ci ne contient
    ...    que les quatre champs du modèle Profile, sans donnée d'authentification.
    La Réponse Ne Contient Que La Clé Profile
    Le Profil Ne Contient Que Les Champs De La Spec

Le Profil Contient Les Informations Du Compte
    [Documentation]    Vérifie que le profil retourné correspond au compte demandé et n'est pas suivi.
    Le Profil Contient Le Nom D'utilisateur Du Compte
    Le Profil Contient La Biographie Du Compte
    Le Profil Contient L'image Du Compte
    Le Profil N'Est Pas Suivi

La Réponse Ne Contient Que La Clé Profile
    [Documentation]    Vérifie que la racine du JSON ne contient que la clé profile, sans objet user ni jeton.
    ${clés_racine}=    Get Dictionary Keys    ${RÉPONSE_API.json()}
    Length Should Be    ${clés_racine}    1
    Should Be Equal    ${clés_racine}[0]    profile

Le Profil Ne Contient Que Les Champs De La Spec
    [Documentation]    Vérifie que l'objet profile ne contient que quatre champs, sans donnée d'authentification.
    ${profil}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile
    ${clés_profil}=    Get Dictionary Keys    ${profil}[0]
    Length Should Be    ${clés_profil}    4

Le Profil Contient Le Nom D'utilisateur Du Compte
    [Documentation]    Vérifie que le nom d'utilisateur retourné correspond au compte demandé.
    ${username_reçu}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile.username
    Should Be Equal    ${username_reçu}[0]    ${UTILISATEUR_TEST}[username]

Le Profil Contient La Biographie Du Compte
    [Documentation]    Vérifie que la biographie retournée correspond à celle du compte.
    ${bio_reçue}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile.bio
    Should Be Equal    ${bio_reçue}[0]    ${UTILISATEUR_TEST}[bio]

Le Profil Contient L'image Du Compte
    [Documentation]    Vérifie que l'URL d'image retournée correspond à celle du compte.
    ${image_reçue}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile.image
    Should Be Equal    ${image_reçue}[0]    ${UTILISATEUR_TEST}[image]

Le Profil N'Est Pas Suivi
    [Documentation]    Vérifie que le champ following est à false pour un profil non suivi.
    ${following}=    Get Value From Json    ${RÉPONSE_API.json()}    $.profile.following
    Should Be Equal    ${following}[0]    ${False}
