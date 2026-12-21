---
name: workflow-github
description: Workflow git et GitHub de Plantation (Release-Driven) - tickets, branches feature/release/hotfix, pull requests, messages de commit, statuts des tickets du projet GitHub, versions, hotfix, et dépôt privé d'exploitation. À charger dès qu'on discute d'un ticket, et avant de créer une branche, commiter, ouvrir ou fusionner une PR, créer ou faire avancer un ticket, préparer une release ou un hotfix.
---

# Workflow GitHub de Plantation (Release-Driven)

Ce fichier couvre le cycle d'un ticket. Ne lire les autres fichiers que pour leur sujet. Quand une règle renvoie à un autre fichier, le lire aussi avant de l'appliquer.

| Sujet | Fichier |
| --- | --- |
| Ticket : modèles, partie fonctionnelle et partie technique, labels, taille, sous-ticket d'exploitation (**à lire dès l'étape 1 de tout ticket**) | [ticket.md](ticket.md) |
| Ticket qui touche la documentation d'exploitation (dépôt privé `plantation-exploitation`) | [exploitation.md](exploitation.md) |
| Hotfix | [hotfix.md](hotfix.md) |
| Cas rares : ticket mis de côté (« mets le ticket xxx de côté »), prototype jetable, PR extérieure | [cas-particuliers.md](cas-particuliers.md) |

## Démarrage du projet (temporaire)
Le projet se construit ticket après ticket : certaines étapes du cycle n'existent pas encore.
- **Jusqu'à la fusion du ticket de la relecture automatique (#3)** : ni relecture IA, ni ruleset sur `main` et `release/*`. À l'étape 4, Claude ouvre les PR directement prêtes (pas en brouillon) et, s'il n'y a aucun check, les fusionne après « je valide le ticket xxx » (`gh pr merge <n> --merge`) ; l'étape 5 se résume à cette fusion. Ce ticket remplace ce point par la relecture IA, le fichier `resultat-checks.md` et le skill `ci-livraison`.
- **Jusqu'à la fusion du ticket de la recette et de la mise en production automatiques (#12)** : pas de recette en ligne. Après la fusion, Claude passe lui-même le ticket en `In QA`, et l'utilisateur recette selon la partie « Recette » du ticket (sur GitHub ou sur le poste de développement). Ce ticket ajoute la recette, la mise en production et le fichier `recette-production.md`.

## Règles de base
- **Ne jamais commiter de lui-même**, dans aucun dépôt : laisser les changements non commités jusqu'à ce que l'utilisateur les ait relus et demande le commit (pour un ticket : « je valide le ticket xxx », qui vaut aussi demande de fusionner ses PR une fois vertes).
- Travailler seulement sur les branches de ticket (`<technical label>/…`, `hotfix/…`). Jamais de commit, fusion ni push sur `main` ou `release/*` sans demande explicite.
- Créer un ticket seulement avec l'accord explicite de l'utilisateur, y compris un ticket de correction découvert en cours de route : proposer les tickets ([ticket.md](ticket.md)), puis remplir leurs champs.
- L'utilisateur ne relit pas les PR : il valide le code avant le commit.
- Claude n'approuve, ne rejette ni ne déclenche jamais un déploiement en production.
- Accès GitHub en HTTPS, authentifié par `gh` (`gh auth setup-git`), pas de SSH (clé à passphrase).
- Aucune modification sans ticket, dans aucun dépôt (documentation d'exploitation comprise).

## Cycle d'un ticket avec Claude
1. **Discussion** : Claude ne crée rien et ne code rien. Il parle du contenu du ticket, pas de son état dans GitHub, et ne demande pas dans quelle version le mettre : en discuter ne veut pas dire le traiter. Avant d'améliorer la solution décrite, il compare ce que fait le projet à la pratique d'une équipe professionnelle (« Comparer aux pratiques professionnelles » ci-dessous). Il repart du sujet du ticket et du code, sans s'en tenir à la solution décrite, et se demande si le ticket est juste, s'il demande des ajustements ou s'il y a mieux à faire (il le propose alors, en disant l'écart avec le ticket). Il vérifie sa taille ([ticket.md](ticket.md), « Taille d'un ticket ») et propose un découpage au besoin. Il passe en revue ce que le ticket change dans le dépôt du site (code, tests, README, `CLAUDE.md`, règles `.claude/rules/`, skills, agents, fiches de décision et dossier d'architecture quand ils existent) et dans la documentation d'exploitation (DEX, PRA, journal) ; s'il touche cette dernière, il a son sous-ticket ([exploitation.md](exploitation.md)). Il dit si le ticket fait un choix d'architecture : si oui, le ticket ajoute sa fiche de décision. Il dit aussi si le ticket change des données et, si oui, comment on pourra toujours remettre la version précédente sans perdre ce que les jardiniers ont saisi ; un ticket dont le but est d'effacer ou de corriger des données le dit dans sa partie fonctionnelle. Il recommande la solution qui suit le standard du framework (documentation, outils), même si elle change plus de code : rester proche de l'existant ou faire moins de changements n'est pas une raison d'en recommander une autre. Il en présente le coût ; l'utilisateur choisit.
2. **Développement**, dès l'accord de l'utilisateur sur la proposition. Claude :
   - crée le ticket s'il n'existe pas, écrit ou met à jour sa partie technique, et le met sans le demander dans la version en cours (champ Release de la `release/*` en développement), avec son Technical label et son Ordre ([ticket.md](ticket.md)). Hors de cet accord, un ticket d'une autre version ou sans version ne se traite pas ;
   - crée la branche depuis `release/vX.Y.Z` (si elle n'existe pas encore, premier ticket de la version : il la crée depuis `main` et la pousse ; push refusé : le dire, sans contourner), avec le numéro du ticket. Documentation d'exploitation : branche depuis `main` ([exploitation.md](exploitation.md)) ;
   - passe le ticket (et son sous-ticket) en `In Progress` et l'attribue à `remi-leconte` ;
   - écrit le code et ses tests **sans commiter**, puis lance l'agent `testeur` avec le ticket et la liste des fichiers modifiés, sans lui dire quels résultats attendre. `testeur` n'écrit rien : il vérifie que chaque cas du ticket et des règles métier a son test, et lance vérifications et tests. Tant qu'il répond `ÉCHEC`, Claude complète, corrige et le relance ; une règle ambiguë ou muette se fait trancher par l'utilisateur ;
   - s'arrête sur une procédure qui se révèle difficile à expliquer, ou pleine d'étapes manuelles et d'exceptions, au lieu de la détailler : il cherche la pratique standard et consulte l'utilisateur avant de continuer sur ce point ;
   - pour un ticket qui ne change que de la documentation, et pour la documentation d'exploitation, relit lui-même son travail avant de rendre la main ([exploitation.md](exploitation.md), « Relecture avant de rendre la main ») ;
   - résume enfin ce qu'il a fait et le résultat des tests (verdict `VALIDÉ` de `testeur`).
3. **Relecture par l'utilisateur** : questions et modifications, faites sans commiter et vérifiées selon « Après une modification » avant de rendre la main.
4. **Validation** (« je valide le ticket xxx », où xxx est le numéro du ticket dans `plantation-site`) : Claude
   - avant chaque push (premier comme après correction), relit le ticket (parties fonctionnelle et technique, sous-ticket compris), la description de la PR et la documentation (celle que liste l'étape 1, les fiches de décision et les commentaires) contre le diff, et met à jour ce qui ne correspond plus : tout comportement ajouté ou changé en route doit y figurer. Un fichier que Claude charge en entier (fichiers d'un skill, `CLAUDE.md`, règles `.claude/rules/`, agents, consignes de relecture) ne dépasse pas 18 000 caractères (`wc -m`) : au-delà, retirer l'inutile ou déplacer des lignes telles quelles dans un autre fichier, jamais les résumer ; dans le ticket en cours s'il cause le dépassement, sinon par un ticket dédié, créé aussitôt avec l'accord de l'utilisateur et traité juste après ;
   - commite **uniquement les fichiers du ticket**, ajoutés un par un (jamais `git add -A` ni `git commit -a`) ; les autres changements du dépôt restent non commités ;
   - pousse, ouvre la PR vers `release/vX.Y.Z` (ou `main` pour l'exploitation) **en brouillon** (`gh pr create --draft`, ou réutilise celle déjà ouverte ; jamais de changement de cible : une PR à la mauvaise cible se ferme et se rouvre), passe le ticket en `In Review`, et fait de même pour le sous-ticket d'exploitation ;
   - une fois toutes les PR du ticket ouvertes, les passe prêtes (`gh pr ready <n> -R remi-leconte/<dépôt>`) ;
   - attend la fin de tous les checks de toutes les PR (`gh pr checks <PR> --watch`), puis passe à l'étape 5.
5. **Résultat des checks** : compte rendu, fusion si tout est vert, corrections si un check est rouge (« Démarrage du projet » ci-dessus tant que la relecture IA n'existe pas).

### Comparer aux pratiques professionnelles
À l'étape 1, Claude se demande comment une équipe professionnelle traite le problème du ticket, dans tous les domaines : code, données, environnements, exploitation, façon de travailler.
- **Le projet suit déjà la pratique** : une phrase le dit, sans plus.
- **Le projet s'en écarte** : la pratique est présentée en premier, comparée à ce que fait le projet et avec son coût, même si elle remet en cause le ticket ou l'existant. L'utilisateur choisit.
- **Source** : une pratique qui change la recommandation est vérifiée dans une source reconnue (documentation officielle, ouvrage ou site de référence), citée avec son lien, jamais donnée de mémoire ; si aucune n'est trouvée, Claude le dit.
- **Taille du projet** : pour une pratique pensée pour de grandes équipes, Claude dit si elle vaut son coût pour un site tenu par une seule personne, ou s'il en existe une version plus légère. Ce qui compte alors est l'effort qu'elle demande au quotidien, pas le nombre de changements à faire pour l'adopter.
- **Signal d'alerte** : une procédure difficile à expliquer, ou pleine d'étapes manuelles et d'exceptions, est signalée à l'utilisateur, et la pratique standard est cherchée au lieu d'améliorer la procédure.

### Après une modification : `testeur` ou vérification directe
`testeur` relit tout le ticket à chaque passage, ce qui coûte cher. Après une modification (demande de l'utilisateur, remarque de la relecture), il n'est relancé que si elle change ce que fait une règle métier (règle ajoutée ou modifiée, nouveau chemin dans son code) ou modifie plus d'une cinquantaine de lignes de code, tests non compris. Sinon, Claude lance lui-même vérifications et tests (commandes du `CLAUDE.md`, « Commandes ») et vérifie que chaque test ajouté échoue avec l'ancien code (par exemple `git stash push <fichier>`, puis `git stash pop`). Une modification de commentaires ou de documentation seule ne demande que la relecture du diff, et pour la documentation d'exploitation la « Relecture avant de rendre la main » de [exploitation.md](exploitation.md).

## Statuts des tickets (champ Status)
| Événement | Statut |
| --- | --- |
| Création | `Backlog`, attribué à personne |
| Début du développement (branche créée) | `In Progress`, attribué à `remi-leconte` jusqu'à `Done` |
| PR ouverte | `In Review` |
| Check rouge | `In Progress`, ou `Rework` si le ticket est déjà passé par la recette (`Rework` se traite comme `In Progress`) |
| PR fusionnée | reste en `In Review` jusqu'au déploiement de la recette (avant le ticket #12 : `In QA` dès la fusion) |
| Recette déployée | `In QA` |
| Recette échouée | `Rework`, posé par l'utilisateur, après en avoir discuté |
| Recette réussie | `Ready to Deploy`, posé par l'utilisateur |
| Mise en production réussie | `Done` |

Le sous-ticket d'exploitation avance à la main, avec ses différences ([exploitation.md](exploitation.md)). Le ticket n'est jamais plus avancé que son sous-ticket, sauf pour la recette, qui se fait sur lui.

## Tickets
- Un seul ticket par besoin, dans `plantation-site` : partie fonctionnelle pour l'utilisateur, puis partie technique ([ticket.md](ticket.md)). La documentation d'exploitation, privée, a son sous-ticket dans `plantation-exploitation`.
- Les numéros sont propres à chaque dépôt (le #1 du site n'est pas le #1 de l'exploitation) : une branche, ses commits et sa PR portent le numéro du ticket **de son dépôt**.
- Chaque ticket est ajouté au projet avec sa Release, son Ordre et, s'il a une branche, son Technical label.

## Branches, commits et PR
- `main` : production ; `release/vX.Y.Z` : les développements d'une version, créée depuis `main` et fusionnée dans `main`. On ne travaille directement sur aucune des deux.
- Branche de ticket : `<technical label>/#<id>-<description>` depuis la `release/vX.Y.Z` du ticket (ou `main` : [exploitation.md](exploitation.md)), fusionnée dans celle-ci par PR (`<description>` : 3 mots maximum, séparés par des tirets, chaque mot compté, même les petits mots d'une expression : `mot-de-passe` en fait 3 ; lettres minuscules sans accent et chiffres ; exemple `feature/#18-plan-du-jardin`). Hotfix : `hotfix/#<id>-<description>` ([hotfix.md](hotfix.md)).
- Commit : `<technical label>(#<id>): <résumé>` (`hotfix(#<id>)` pour un hotfix), avec le label du ticket même pour corriger un premier commit ; corps facultatif (pourquoi, ce qu'il faut savoir). Résumé en français, au présent, sans majuscule initiale ni point final ; la première ligne, préfixe compris, fait 72 caractères maximum (comptés en caractères, pas en octets) ; il décrit ce que fait le commit. Exemple : `feature(#18): ajoute les angles du plan`. Un commit = un sujet.
- Les hooks de `.githooks/` (branchés sur le site et l'exploitation par `preparer-poste.sh`, `core.hooksPath`) :
  - `commit-msg` refuse un résumé de plus de 72 caractères, un préfixe absent et `Co-Authored-By` ; les messages de git (`Merge …`, `Revert …`) y échappent ;
  - `pre-push` refuse le premier envoi d'une branche dont le nom n'est ni `main`, ni `release/vX.Y.Z`, ni une branche de ticket ou de hotfix conforme ; une branche déjà envoyée n'est pas contrôlée, car la renommer fermerait sa PR.

  Corriger le message ou renommer la branche (`git branch -m`) et recommencer, jamais `--no-verify` ; sur un nouveau poste ou un dépôt recloné, relancer `preparer-poste.sh` pour rebrancher les hooks.
- PR : titre `#<id> <titre du ticket>` ; description : ce qui change, comment le tester, `Refs #<id>` (ou `Refs remi-leconte/plantation-site#<id>` depuis l'exploitation) ; cible : la `release/vX.Y.Z` du ticket (ou `main`), dans le même dépôt.
- Fusion : par commit de fusion seulement (`gh pr merge <n> --merge`), seule méthode autorisée dans les réglages des deux dépôts ; GitHub supprime alors la branche distante.

## Repères
- Projet GitHub **Plantation** (n° 8, propriétaire `remi-leconte`), commun aux deux dépôts. Champs : **Release** (version), **Technical label** (une valeur parmi `feature`, `fix`, `refactor`, `infra`, `docs`, `tests`, préfixe de la branche), **Functional labels** (plusieurs valeurs : [ticket.md](ticket.md)), **Ordre** (rang de traitement, rempli par Claude). Les labels des dépôts (`bug`, `enhancement`…) ne servent pas.
- Version `vX.Y.Z` : une release est `vX.Y.0`, un hotfix incrémente le dernier chiffre. Versions `v0.Y.0` jusqu'à la mise en ligne, qui sera la `v1.0.0`.
- Identifiants pour `gh project item-edit --project-id <projet> --id <élément> --field-id <champ> --single-select-option-id <option>` :
  - projet `PVT_kwHOAjbdoM4Bwo0o` ;
  - élément d'un ticket : `gh project item-list 8 --owner remi-leconte --limit 300 --format json --jq '.items[]|select(.content.number==<n> and (.content.repository|test("<dépôt>")))|.id'` (ou la sortie de `gh project item-add`) ;
  - Status `PVTSSF_lAHOAjbdoM4Bwo0ozhukR3k` : Backlog `fbf43620`, In Progress `276c3799`, Rework `46c3f668`, In Review `6c585016`, In QA `b3ce2de3`, Ready to Deploy `23ef6e2b`, Done `5392a56c` ;
  - Technical label `PVTSSF_lAHOAjbdoM4Bwo0ozhukiNo` : feature `c61b353b`, fix `3316ddd5`, refactor `bb9c72a9`, infra `b59227d6`, docs `64fddf13`, tests `ac03f824` ;
  - Release `PVTSSF_lAHOAjbdoM4Bwo0ozhukiNk` : une option par version, à lire avec `gh project field-list 8 --owner remi-leconte --format json` ;
  - Ordre `PVTF_lAHOAjbdoM4Bwo0ozhukiNw` : nombre (`--number <n>`).
