# Ticket

Chaque besoin a **un seul ticket**, dans `plantation-site`, même un travail purement technique (CI, refactor, infra, hotfix) : il y a presque toujours quelque chose à recetter. Le ticket a deux parties :
- **la partie fonctionnelle**, pour l'utilisateur : ce qu'on fait, pourquoi, où, et ce qu'il faudra recetter, sans entrer dans le code ;
- **la partie technique** (`## Technique`, en fin de ticket), pour le développement : le problème technique, ce qu'il y a à faire, les questions techniques encore ouvertes. Elle est écrite ou complétée à l'étape 1 du cycle, et mise à jour jusqu'à la fusion.

Quand le ticket touche la documentation d'exploitation, privée, il a un **sous-ticket** dans `plantation-exploitation` ([exploitation.md](exploitation.md)), qui porte la branche, les commits et la PR de ce dépôt.

## Création
- Dans `plantation-site`, à partir d'un modèle de `.github/ISSUE_TEMPLATE/` : `evolution.md` (nouveau besoin, changement, travail technique) ou `anomalie.md` (problème constaté). Claude suit le modèle et crée le ticket avec `gh issue create -R remi-leconte/plantation-site --title … --body-file …`. Un ticket créé avant sa discussion n'a pas encore de partie technique.
- Ajouté au projet (`gh project item-add 8 --owner remi-leconte --url <ticket>`) avec : Status `Backlog`, sa Release, son Ordre, ses Functional labels (ci-dessous) et, s'il a une branche dans le site, son Technical label.
- **Ordre** : rang de traitement sur le tableau. Claude le donne à la création, à la suite des tickets déjà prévus, ou au rang décidé avec l'utilisateur, en décalant les suivants. Un sous-ticket prend le rang de son ticket.
- Sous-ticket d'exploitation : créé dans `plantation-exploitation`, première ligne `Ticket : remi-leconte/plantation-site#<n>`, puis rattaché : `gh api -X POST repos/remi-leconte/plantation-site/issues/<n>/sub_issues -F sub_issue_id=<id>`, où `<id>` est l'identifiant interne du sous-ticket (`gh api repos/remi-leconte/plantation-exploitation/issues/<numéro> --jq .id`), pas son numéro. Il a sa Release, son Ordre et son Technical label ; pas de Functional labels.

## Functional labels
Champ à plusieurs valeurs du projet, rempli par Claude à la création du ticket (pas du sous-ticket). Chaque valeur a sa description dans le projet. On met :
- **une nature** : Nouvelle fonctionnalité, Amélioration, Nouvelle règle métier, Suppression (modèle évolution) ; Anomalie, Problème d'affichage, Règle métier non respectée (modèle anomalie) ; Sans changement visible (travail de fond) ; Question / à étudier ;
- **une gravité**, pour une anomalie seulement : Critique, Majeur, Mineur. Elle dit l'effet pour l'utilisateur ; quand la traiter relève du champ Priority ;
- **une ou plusieurs parties concernées** : Compte, Plan du jardin, Site web (le site en général, sans partie précise, et le travail de fond) ; plus Sécurité si le ticket touche aux données exposées, aux mots de passe ou aux droits d'accès. Une nouvelle partie du site ajoute sa valeur au champ, avec sa description, en gardant les identifiants des valeurs existantes (`updateProjectV2Field` avec l'`id` de chaque option, sinon les valeurs déjà posées sont perdues).

`gh project item-edit` ne sait pas écrire un champ à plusieurs valeurs : passer par `gh api graphql`, mutation `updateProjectV2ItemFieldValue` avec `value: {multiSelectOptionIds: [...]}` (champ `PVTMSF_lAHOAjbdoM4Bwo0ozhukiNs`). Les identifiants des valeurs se lisent par `node(id: "<champ>") { ... on ProjectV2MultiSelectField { multiSelectOptions { id name } } }`.

## Partie fonctionnelle : pour quelqu'un qui connaît le jardin, pas le code
- **Seulement ce qui intéresse le lecteur** (métier, utilisateur, testeur) : ce qu'il voit, ce qu'il fait, ce qu'il vérifie. Le travail de mise en place (commandes, réglages, étapes de l'administrateur) va dans la partie technique. La partie fonctionnelle n'est pas une documentation.
- **Jamais Claude** : ni nommé, ni décrit (« contrôle par Claude », « Claude fournit… »). Quand le testeur doit transmettre ou recevoir quelque chose de technique (un code, un fichier de réglage), c'est « à un administrateur » ou « d'un administrateur » ; un contrôle qui n'est pas à la main se dit sans dire qui le fait (« vérifié par les tests automatiques », « vérifié sur les services d'hébergement »).
- Aucun terme technique : ni fichier, composant, route, champ, table, code HTTP, ni « API », « base », « migration », « requête ». On parle de pages, boutons, messages, rôles (visiteur, jardinier), jardin, plan, points, plantes.
- **Critères d'acceptation** : numérotés, au format « Étant donné… quand… alors… », un comportement observable chacun, cas refusés compris. Ce que le ticket ne change pas mais qu'on pourrait croire touché a aussi son critère.
- **Décision métier** : ce que la partie technique aurait tranché seule (quoi garder, quoi afficher, quel message) va dans « À trancher » jusqu'à la réponse de l'utilisateur, puis dans les critères.
- **Travail sans changement visible** : « Besoin » donne la raison (fiabilité, sécurité, maintenance, coût), « Attendu » dit « Rien de visible » et ce qui change en coulisse, la recette est la non-régression des pages concernées.
- **Recette** : les étapes à suivre sur la recette (ou, tant qu'elle n'existe pas, sur GitHub ou le poste de développement), et ce qui ne se vérifie pas à la main, avec la façon dont c'est vérifié (tests automatiques, contrôle sur les services d'hébergement). Un critère qui ne se vérifie qu'en production est dit comme tel.
- **Cases de la recette** : chaque ligne de la liste « Recette » commence par une case vide (`- [ ] `), que seul l'utilisateur coche en recettant. Avant de modifier le texte d'un ticket, Claude le relit juste avant d'écrire et garde les cases cochées (`- [x] `) des lignes conservées ; une ligne cochée reformulée garde sa case si son sens ne change pas, sinon elle repart vide et Claude le signale à l'utilisateur. Limite : une case cochée pendant les quelques secondes de l'écriture peut être perdue ; la vérifier après chaque modification du ticket.
- **Limites acceptées** : dites en termes métier ; leur détail technique reste dans la partie technique.

## Partie technique
- Sous `## Technique` : `### Problème` (ce qui manque ou ne va pas, techniquement), `### À faire` (fichiers, réglages, commandes, documentation à mettre à jour), `### À trancher (technique)` (retirée quand tout est tranché), et au besoin `### Vérification` (ce qui ne se vérifie qu'après coup).
- Les termes techniques y sont permis ; rien d'une infrastructure privée (dépôt public) : pour un secret, seulement son nom et où il est rangé.
- Un déplacement de lignes pour la limite des 18 000 caractères y est noté (ligne déplacée, fichier d'arrivée, règle des 18 000), comme dans la description de la PR.

## Taille d'un ticket
Plus un ticket est gros, plus les rondes de relecture IA sont nombreuses et coûteuses. Trois signaux (pas des limites : l'utilisateur décide) font proposer un découpage à l'étape 1 :
- **plus d'un domaine** ci-dessous, sauf un second domaine qui ne fait qu'utiliser le premier (l'écran qui appelle la route serveur créée dans le même ticket) ;
- **plus de 5 ou 6 règles métier** ajoutées ou modifiées ;
- **plus d'environ 300 lignes modifiées dans des fichiers existants**, tests non compris (un fichier nouveau ne compte pas, mais au-delà d'environ 300 lignes c'est aussi à discuter).

Domaines : écrans et composants ; plan du jardin (affichage, édition) ; relevé en réalité augmentée ; routes serveur et droits d'accès ; données (schéma, migrations) ; comptes et session ; CI et workflows ; déploiement. La liste se complète quand l'application grandit.

Un ticket sans relecture IA (avant le ticket #3, prototype jetable) n'a pas de rondes de relecture : sa taille se discute seulement si elle gêne la relecture de l'utilisateur.

## Dans le cycle d'un ticket
- **Étape 1** : Claude propose les changements de la partie fonctionnelle et le contenu de la partie technique, dans la conversation, en phrases courtes ; l'utilisateur valide.
- **Étape 2** : Claude crée ou met à jour le ticket (et son sous-ticket). Il donne le ticket à `testeur` : chaque critère d'acceptation que le diff touche est un cas à couvrir.
- **Étape 4** : le ticket est relu contre le diff : un critère changé en route y est corrigé. Un critère qui crée ou change une règle métier met à jour le skill `regles-metier` (créé par le premier ticket qui ajoute une règle métier).

## Statuts
Le ticket suit [SKILL.md](SKILL.md), « Statuts des tickets ». La recette se fait sur lui :
- `In QA` : quand sa PR est fusionnée et la recette déployée (avant le ticket #12 : dès la fusion), et que son sous-ticket éventuel y est ;
- `Ready to Deploy` ou `Rework` : posé par l'utilisateur, selon le résultat de la recette (seul le `Rework` dû à un check rouge, sur un ticket déjà passé par la recette, est posé par Claude) ;
- `Done` : après la mise en production, quand son sous-ticket y est, et après la confirmation de l'utilisateur pour un critère qui ne se vérifie qu'en production.
