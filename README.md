# Plantation

Site de suivi des plantes et arbres de son jardin : chaque jardinier dessine le plan de son jardin, à la main ou en relevant les points avec son téléphone, et y place ses plantes.

Le site est en construction : il n'est pas encore en ligne.

## Comment le projet est développé

Le projet est développé avec [Claude Code](https://claude.com/claude-code) : le développeur décide, Claude Code exécute. Chaque changement part d'un ticket, est relu avant d'être enregistré, puis recetté avant d'être mis en production. Le cycle d'un ticket est décrit dans le skill [`workflow-github`](.claude/skills/workflow-github/SKILL.md).

| Fichier | Rôle |
| --- | --- |
| [`CLAUDE.md`](CLAUDE.md) | Instructions générales lues par Claude Code |
| [`.claude/skills/workflow-github/`](.claude/skills/workflow-github/SKILL.md) | Workflow git et GitHub : tickets, branches, pull requests, versions, hotfix |
| [`.claude/agents/testeur.md`](.claude/agents/testeur.md) | Agent qui vérifie qu'un ticket est couvert par des tests et que ces tests passent |
| [`.github/ISSUE_TEMPLATE/`](.github/ISSUE_TEMPLATE/) | Modèles de tickets : évolution et anomalie |
| [`.githooks/`](.githooks/) | Contrôles du format des messages de commit et des noms de branche |
| [`preparer-poste.sh`](preparer-poste.sh) | Prépare un poste : clone la documentation d'exploitation et branche les contrôles |

La documentation d'exploitation est tenue dans un dépôt privé, `plantation-exploitation`. Aucun secret n'y est écrit.

## Démarrer

```sh
mkdir plantation && cd plantation
git clone https://github.com/remi-leconte/plantation-site.git site
site/preparer-poste.sh
```

Le site et la documentation d'exploitation se retrouvent côte à côte, dans `plantation/site` et `plantation/exploitation`. Lancer ensuite Claude Code dans `plantation/site`.
