Language: French

*** Paramètres ***
Documentation    Préparation du compte de test et des données de mise à jour du profil utilisateur.

Ressource        ../../authentification/mots_cles/connexion_mots_cles.resource


*** Variables ***
${NOUVELLES_VALEURS}    ${None}


*** Mots-Clés ***
Je Prépare Un Compte De Test Pour La Mise À Jour
    [Documentation]    Enregistre un compte unique via l'API et génère de nouvelles valeurs
    ...    distinctes pour chaque champ.
    Préparer Le Compte De Connexion
    &{nouvelles_valeurs}=    Générer Les Nouvelles Valeurs Du Profil    ${UTILISATEUR_TEST}[username]
    VAR    ${NOUVELLES_VALEURS}=    &{nouvelles_valeurs}    scope=SUITE

Générer Les Nouvelles Valeurs Du Profil
    [Documentation]    Génère une valeur distincte pour chacun des cinq champs modifiables du profil.
    [Arguments]    ${identifiant_actuel}
    VAR    ${nouvel_identifiant}=    ${identifiant_actuel}_maj
    VAR    &{valeurs}=    image=https://api.realworld.show/images/${identifiant_actuel}.png
    ...    username=${nouvel_identifiant}
    ...    bio=Biographie de ${identifiant_actuel}
    ...    email=${nouvel_identifiant}@${DOMAINE_E_MAIL_TEST}
    ...    password=MotDePasseMaj_${identifiant_actuel}!
    RETURN    ${valeurs}
