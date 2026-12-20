---
name: diagnostiquer-echec
description: À utiliser quand un test Robot Framework (E2E ou API) échoue, pour en diagnostiquer la cause sans masquer le problème et rendre la main à l'humain avec des preuves.
---

# Diagnostiquer un échec

Les règles de `AGENTS.md` s'appliquent en premier. Ce skill les complète.

## Étapes
1. Lis `results/log.html` ou `results/output.xml` : mot-clé en échec et message exact.
2. E2E : ouvre la trace (`rfbrowser show-trace <fichier>`) et la capture d'écran d'échec.
3. API : compare la requête et la réponse avec la section de la spec de l'endpoint.
4. Classe la cause, avec la preuve :
   - erreur du test (sélecteur, donnée, mot-clé, ordre des étapes) ;
   - écart entre la spec et l'application ;
   - instabilité (timing, environnement, réseau) ;
   - inconnue.
5. Erreur du test : corrige. 3 tentatives au total, au maximum.
6. Toute autre cause, ou après 3 tentatives : STOP. Rends la main avec le rapport.

## Interdit pour « faire passer » un test
- Ajouter `Sleep` ou `Wait Until Keyword Succeeds` (ce dernier seulement après validation).
- Augmenter un timeout.
- Affaiblir, commenter ou supprimer une assertion, ou mettre un `Skip`.
- Changer la valeur attendue pour qu'elle colle au résultat obtenu.
- Qualifier l'échec de « bug applicatif » : c'est l'humain qui tranche.

## Rapport
```
Test : <nom + fichier>
Erreur : <message exact>
Cause probable : <catégorie> — <preuve : extrait de log, section de spec, capture>
Tentatives : <n>/3 — <ce qui a été essayé>
Décision demandée : <question au format de AGENTS.md>
```
