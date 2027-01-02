Language: French

*** Paramètres ***
Documentation            Cas de test nominal du endpoint d'abonnement à un utilisateur
...                      (POST /api/profiles/:username/follow).

Ressource                ../../../../communs/mots_cles/api_commun.resource
Ressource                ../../mots_cles/profil_mots_cles.resource

Mise En Place De Test    Préparer Deux Comptes Pour Le Suivi
Démontage De Test        Nettoyer Le Suivi Et La Session API

Étiquette De Test        happy    exigence-follow-user


*** Cas De Test ***
Un Utilisateur Authentifié Peut S'Abonner À Un Autre Compte
    [Documentation]    Un appel POST /api/profiles/:username/follow avec un jeton valide renvoie 200
    ...    et le profil du compte cible marqué comme suivi, effet de bord confirmé par un GET.
    [Étiquette]    smoke    cas-follow-user-nominal-01
    Étant Donné Que Je Dispose De Deux Comptes Distincts
    Lorsque Je M'Abonne Au Compte Via L'API
    Alors La Réponse A Le Statut 200
    Et Le Type De Contenu De La Réponse Est Application/Json
    Et La Réponse Respecte Le Schéma Profile De La Spec
    Et La Réponse Est Conforme Au Modèle Profile De La Spec
    Et Le Profil Contient Les Informations Du Compte Suivi
    Et Le Compte Suivi Est Marqué Comme Suivi
    Et Je Récupère Le Profil Du Compte Suivi Via L'API
    Et Le Compte Suivi Est Marqué Comme Suivi
