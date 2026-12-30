Language: French

*** Paramètres ***
Documentation            Cas de test nominaux du endpoint de mise à jour de l'utilisateur courant (PUT /api/user) :
...                      un cas de test par champ accepté par la spec (email, username, bio, image, password).

Ressource                ../../../../communs/mots_cles/api_commun.resource
Ressource                ../../../authentification/donnees/utilisateur.resource

Mise En Place De Test    Préparer Un Compte Et Son Jeton

Étiquette De Test        happy    exigence-mise-a-jour-utilisateur


*** Variables ***
${JETON_UTILISATEUR}                    ${None}
${CHAMP_MIS_A_JOUR}                     ${None}
${NOUVELLE_VALEUR}                      ${None}
${CHEMIN_SCHEMA_BIO}                    ${CURDIR}/../../schemas/utilisateur_bio_schema.json
${CHEMIN_SCHEMA_IMAGE}                  ${CURDIR}/../../schemas/utilisateur_image_schema.json
${CHEMIN_SCHEMA_UTILISATEUR_MODIFIE}    ${CHEMIN_SCHEMA_UTILISATEUR}


*** Cas De Test ***
Un Utilisateur Authentifié Peut Mettre À Jour Son Adresse E-Mail
    [Documentation]    Une mise à jour du champ email avec une adresse valide renvoie 200
    ...    et persiste la nouvelle adresse.
    [Étiquette]    smoke    cas-mise-a-jour-utilisateur-nominal-email-01
    Étant Donné Que Je Dispose D'un Compte Enregistré Et De Son Jeton
    Lorsque Je Mets À Jour L'adresse E-Mail Via L'API
    Alors La Réponse Est Conforme À La Spec Pour Un Utilisateur Modifié
    Et La Réponse Contient La Nouvelle Valeur Du Champ Mis À Jour
    Et La Réponse Contient Le Nom D'utilisateur Du Compte
    Et La Réponse Contient Un Jeton D'authentification Non Vide
    Et La Réponse Contient Une Biographie Nulle
    Et La Réponse Contient Une Image Nulle
    Et La Nouvelle Valeur Du Champ Mis À Jour Est Persistée

Un Utilisateur Authentifié Peut Mettre À Jour Son Nom D'utilisateur
    [Documentation]    Une mise à jour du champ username renvoie 200 et persiste le nouveau nom d'utilisateur.
    [Étiquette]    cas-mise-a-jour-utilisateur-nominal-username-02
    Étant Donné Que Je Dispose D'un Compte Enregistré Et De Son Jeton
    Lorsque Je Mets À Jour Le Nom D'utilisateur Via L'API
    Alors La Réponse Est Conforme À La Spec Pour Un Utilisateur Modifié
    Et La Réponse Contient La Nouvelle Valeur Du Champ Mis À Jour
    Et La Réponse Contient L'adresse E-Mail Du Compte
    Et La Réponse Contient Un Jeton D'authentification Non Vide
    Et La Réponse Contient Une Biographie Nulle
    Et La Réponse Contient Une Image Nulle
    Et La Nouvelle Valeur Du Champ Mis À Jour Est Persistée

Un Utilisateur Authentifié Peut Mettre À Jour Sa Biographie
    [Documentation]    Une mise à jour du champ bio renvoie 200 et persiste la nouvelle biographie.
    [Étiquette]    cas-mise-a-jour-utilisateur-nominal-bio-03
    Étant Donné Que Je Dispose D'un Compte Enregistré Et De Son Jeton
    Lorsque Je Mets À Jour La Biographie Via L'API
    Alors La Réponse Est Conforme À La Spec Pour Un Utilisateur Modifié
    Et La Réponse Contient La Nouvelle Valeur Du Champ Mis À Jour
    Et La Réponse Contient Le Nom D'utilisateur Du Compte
    Et La Réponse Contient L'adresse E-Mail Du Compte
    Et La Réponse Contient Un Jeton D'authentification Non Vide
    Et La Réponse Contient Une Image Nulle
    Et La Nouvelle Valeur Du Champ Mis À Jour Est Persistée

Un Utilisateur Authentifié Peut Mettre À Jour Son Image
    [Documentation]    Une mise à jour du champ image renvoie 200 et persiste la nouvelle URL d'image.
    [Étiquette]    cas-mise-a-jour-utilisateur-nominal-image-04
    Étant Donné Que Je Dispose D'un Compte Enregistré Et De Son Jeton
    Lorsque Je Mets À Jour L'image Via L'API
    Alors La Réponse Est Conforme À La Spec Pour Un Utilisateur Modifié
    Et La Réponse Contient La Nouvelle Valeur Du Champ Mis À Jour
    Et La Réponse Contient Le Nom D'utilisateur Du Compte
    Et La Réponse Contient L'adresse E-Mail Du Compte
    Et La Réponse Contient Un Jeton D'authentification Non Vide
    Et La Réponse Contient Une Biographie Nulle
    Et La Nouvelle Valeur Du Champ Mis À Jour Est Persistée

Un Utilisateur Authentifié Peut Mettre À Jour Son Mot De Passe
    [Documentation]    Une mise à jour du champ password renvoie 200 et permet de se connecter
    ...    avec le nouveau mot de passe.
    [Étiquette]    cas-mise-a-jour-utilisateur-nominal-password-05
    Étant Donné Que Je Dispose D'un Compte Enregistré Et De Son Jeton
    Lorsque Je Mets À Jour Le Mot De Passe Via L'API
    Alors La Réponse Est Conforme À La Spec Pour Un Utilisateur Modifié
    Et La Réponse Contient Le Nom D'utilisateur Du Compte
    Et La Réponse Contient L'adresse E-Mail Du Compte
    Et La Réponse Contient Un Jeton D'authentification Non Vide
    Et La Réponse Contient Une Biographie Nulle
    Et La Réponse Contient Une Image Nulle
    Et Le Nouveau Mot De Passe Permet De Se Connecter


*** Mots-Clés ***
Préparer Un Compte Et Son Jeton
    [Documentation]    Enregistre un compte de test unique via l'API et conserve son jeton pour le test.
    VAR    ${CHEMIN_SCHEMA_UTILISATEUR_MODIFIE}=    ${CHEMIN_SCHEMA_UTILISATEUR}    scope=SUITE
    &{compte}=    Générer Un Utilisateur De Test
    Create Session    api    ${API_URL}
    VAR    &{corps_inscription}=    user=${compte}
    ${réponse_inscription}=    POST On Session    api    /users    json=${corps_inscription}    expected_status=any
    Should Be Equal As Integers    ${réponse_inscription.status_code}    201
    ${jeton}=    Get Value From Json    ${réponse_inscription.json()}    $.user.token
    Should Not Be Empty    ${jeton}[0]
    VAR    ${UTILISATEUR_TEST}=    &{compte}    scope=SUITE
    VAR    ${JETON_UTILISATEUR}=    ${jeton}[0]    scope=SUITE

Je Dispose D'un Compte Enregistré Et De Son Jeton
    [Documentation]    Vérifie que le compte et le jeton préparés en mise en place sont disponibles.
    Should Not Be Empty    ${JETON_UTILISATEUR}
    Should Not Be Equal    ${UTILISATEUR_TEST}[email]    ${EMPTY}

Je Mets À Jour L'adresse E-Mail Via L'API
    [Documentation]    Envoie une requête PUT /api/user avec une nouvelle adresse e-mail unique.
    ${identifiant}=    Générer Une Valeur Unique    qa_1710_
    VAR    ${nouvelle_adresse}=    ${identifiant}@${DOMAINE_E_MAIL_TEST}
    Envoyer La Mise À Jour Du Champ    email    ${nouvelle_adresse}

Je Mets À Jour Le Nom D'utilisateur Via L'API
    [Documentation]    Envoie une requête PUT /api/user avec un nouveau nom d'utilisateur unique.
    ${nouveau_nom}=    Générer Une Valeur Unique    qa_1710_
    Envoyer La Mise À Jour Du Champ    username    ${nouveau_nom}

Je Mets À Jour La Biographie Via L'API
    [Documentation]    Envoie une requête PUT /api/user avec une nouvelle biographie unique.
    ${nouvelle_bio}=    Générer Une Valeur Unique    Biographie QA qa_1710_
    VAR    ${CHEMIN_SCHEMA_UTILISATEUR_MODIFIE}=    ${CHEMIN_SCHEMA_BIO}    scope=SUITE
    Envoyer La Mise À Jour Du Champ    bio    ${nouvelle_bio}

Je Mets À Jour L'image Via L'API
    [Documentation]    Envoie une requête PUT /api/user avec une URL d'image tirée de la spec.
    VAR    ${CHEMIN_SCHEMA_UTILISATEUR_MODIFIE}=    ${CHEMIN_SCHEMA_IMAGE}    scope=SUITE
    Envoyer La Mise À Jour Du Champ    image    https://i.stack.imgur.com/xHWG8.jpg

Je Mets À Jour Le Mot De Passe Via L'API
    [Documentation]    Envoie une requête PUT /api/user avec un nouveau mot de passe.
    Envoyer La Mise À Jour Du Champ    password    NouveauMotDePasseTest456!

Envoyer La Mise À Jour Du Champ
    [Documentation]    Construit un corps PUT /api/user avec un seul champ mis à jour et conserve la réponse.
    [Arguments]    ${champ}    ${nouvelle_valeur}
    VAR    &{corps_utilisateur}=    ${champ}=${nouvelle_valeur}
    VAR    &{corps_requete}=    user=${corps_utilisateur}
    VAR    &{headers_auth}=    Authorization=Token ${JETON_UTILISATEUR}
    ${réponse}=    PUT On Session
    ...    api
    ...    /user
    ...    json=${corps_requete}
    ...    headers=${headers_auth}
    ...    expected_status=any
    VAR    ${RÉPONSE_API}=    ${réponse}    scope=SUITE
    VAR    ${CHAMP_MIS_A_JOUR}=    ${champ}    scope=SUITE
    VAR    ${NOUVELLE_VALEUR}=    ${nouvelle_valeur}    scope=SUITE

La Réponse Est Conforme À La Spec Pour Un Utilisateur Modifié
    [Documentation]    Vérifie le statut 200, le Content-Type et le schéma utilisateur de la spec.
    La Réponse A Le Statut 200
    Le Type De Contenu De La Réponse Est Application/Json
    La Réponse Respecte Le Schéma Utilisateur Modifié De La Spec

La Réponse Respecte Le Schéma Utilisateur Modifié De La Spec
    [Documentation]    Valide que la réponse correspond au schéma strict attendu selon le champ modifié.
    Validate Json By Schema File    ${RÉPONSE_API.json()}    ${CHEMIN_SCHEMA_UTILISATEUR_MODIFIE}

La Réponse Contient La Nouvelle Valeur Du Champ Mis À Jour
    [Documentation]    Vérifie que le champ mis à jour dans la réponse contient la nouvelle valeur envoyée.
    ${valeur_reçue}=    Get Value From Json    ${RÉPONSE_API.json()}    $.user.${CHAMP_MIS_A_JOUR}
    Should Be Equal    ${valeur_reçue}[0]    ${NOUVELLE_VALEUR}

La Nouvelle Valeur Du Champ Mis À Jour Est Persistée
    [Documentation]    Vérifie l'effet de bord : GET /api/user renvoie la nouvelle valeur du champ mis à jour.
    VAR    &{headers_auth}=    Authorization=Token ${JETON_UTILISATEUR}
    ${réponse_get}=    GET On Session    api    /user    headers=${headers_auth}    expected_status=any
    Should Be Equal As Integers    ${réponse_get.status_code}    200
    ${valeur_récupérée}=    Get Value From Json    ${réponse_get.json()}    $.user.${CHAMP_MIS_A_JOUR}
    Should Be Equal    ${valeur_récupérée}[0]    ${NOUVELLE_VALEUR}

Le Nouveau Mot De Passe Permet De Se Connecter
    [Documentation]    Vérifie l'effet de bord : une connexion avec le nouveau mot de passe renvoie 200 et un jeton.
    VAR    &{identifiants}=    email=${UTILISATEUR_TEST}[email]    password=${NOUVELLE_VALEUR}
    VAR    &{corps_connexion}=    user=${identifiants}
    ${réponse_connexion}=    POST On Session    api    /users/login    json=${corps_connexion}    expected_status=any
    Should Be Equal As Integers    ${réponse_connexion.status_code}    200
    ${jeton}=    Get Value From Json    ${réponse_connexion.json()}    $.user.token
    Should Not Be Empty    ${jeton}[0]
