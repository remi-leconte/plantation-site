# Plantation

Site de suivi des plantes et arbres d'un jardin : chaque jardinier dessine le plan de son jardin, à la main ou en relevant les points avec son téléphone (réalité augmentée), et y place ses plantes. Pas encore en ligne : versions `v0.Y.0` jusqu'à la mise en ligne.

## Dépôts
- Ce dépôt, `remi-leconte/plantation-site` (public) : le code du site, la configuration de Claude Code (`CLAUDE.md`, `.claude/skills/`, `.claude/agents/`) et tous les tickets.
- `../exploitation`, `remi-leconte/plantation-exploitation` (privé) : la documentation des services réels (comptes et services d'hébergement, rangement des secrets, déploiement, sauvegardes, reprise, journal). Accessible à Claude Code par `.claude/settings.json` ; un changement s'y commite dans ce dépôt-là. Ne rien en recopier dans un dépôt public.
- `preparer-poste.sh` clone l'exploitation au bon endroit et branche les hooks de `.githooks/` sur les deux dépôts.

## Pile
Nuxt, hébergé sur Cloudflare Workers, base Cloudflare D1, développement dans Docker (rien d'installé sur l'hôte). Le code et ses commandes arrivent avec le ticket de création de l'application.

## Où trouver une information
Ouvrir le document **avant** d'agir, dans les cas de la dernière colonne (un skill se charge par son nom).

| Document | Ce qu'on y trouve | Quand l'ouvrir |
| --- | --- | --- |
| Skill `workflow-github` | cycle d'un ticket (discussion, développement sans commit, relecture par l'utilisateur, « je valide le ticket xxx », fusion), écriture d'un ticket, branches, commits, PR, statuts, versions, hotfix, documentation d'exploitation | dès qu'on discute d'un ticket, avant de modifier un fichier d'un des deux dépôts (jamais sans ticket), et avant toute action git ou GitHub |
| `../exploitation/` (privé ; commencer par son `README.md`) | les services réels : comptes, secrets et leur rangement, sauvegardes, reprise, journal | pour toute question sur les services d'hébergement ; ne rien en recopier ici |

**Une information à un seul endroit** : elle s'écrit dans le document dont c'est le sujet. Les autres y renvoient par un lien qui dit ce qu'on y trouve, sans la recopier ni la résumer ; ici, le renvoi dit aussi quand ouvrir le document. Une valeur écrite dans une commande ou un bloc à copier n'est pas une recopie, car cette commande ou ce bloc doit fonctionner tel quel. Une interdiction importante peut être rappelée en clair à côté du lien. Exception : le résumé des règles métier ci-dessous, gardé parce qu'il est chargé à chaque session. Un nouveau document (skill, fiches de décision, dossier d'architecture, règles `.claude/rules/`) prend sa ligne dans le tableau ci-dessus.

**Après un résumé de la conversation** : un skill marqué tronqué (« skill content truncated ») se relit en entier (`Read` sur son `SKILL.md`) avant de continuer, pour ne pas appliquer de mémoire les règles coupées.

## Règles métier
Résumé des règles décidées ; le détail ira dans le skill `regles-metier`, créé par le premier ticket qui en ajoute une.
- n'importe qui peut créer un compte ;
- sans être connecté, on ne voit que la page d'accueil ;
- un jardinier ne voit que son propre jardin ;
- un compte a un seul jardin, mais rien ne doit empêcher d'en permettre plusieurs plus tard.
