# Hotfix

Correctif urgent de la production. Un hotfix passe par une release dédiée : seule la fusion d'une `release/vX.Y.Z` dans `main` part en production, avec ce qui a été recetté. Version, nom de branche et préfixe des commits : [SKILL.md](SKILL.md) (« Repères », « Branches, commits et PR »). Comme tout ticket, il a son ticket (modèle `anomalie.md`, [ticket.md](ticket.md)).
1. Créer depuis `main` la release de la version corrigée (exemple : `release/v1.2.1`), puis `hotfix/#<id>-<description>` depuis cette release, et corriger.
2. La PR du hotfix vise cette release : sa fusion déploie la recette, comme pour un ticket. La recette affiche alors le hotfix, et non plus la release en cours.
3. Une fois validé :
   - fusionner la release du hotfix dans `main`, qui part en production comme une release ;
   - fusionner ensuite `main` dans toutes les branches `release/*` en cours de développement.
