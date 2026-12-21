# Cas particuliers du cycle d'un ticket

## Mettre un ticket de côté
Sur « mets le ticket xxx de côté » (valant validation de ce commit), Claude commite le travail en cours sur la branche du ticket, au format habituel, avec un résumé qui dit où il en est, et pousse la branche, **sans ouvrir de PR** : rien n'est déclenché (ni CI, ni relecture, ni recette). Le ticket reste en `In Progress`. À la reprise, Claude fusionne la release dans la branche si elle a avancé, puis le cycle reprend à l'étape 2.

## Prototype jetable
Ticket d'essai dont le code ne doit jamais entrer dans le site (exemple : l'essai du relevé en réalité augmentée), nature « Question / à étudier », Technical label `tests`.
- Branche `tests/#<id>-<description>` depuis la release en cours, commits au format habituel, après validation de l'utilisateur comme pour un ticket ; poussée **sans PR** : jamais fusionnée, donc sans relecture IA ni recette déployée.
- Mise en ligne à la main sur une adresse temporaire, décrite dans la partie technique du ticket, et retirée après l'essai.
- Statuts : `In Progress` pendant le développement ; `In QA` quand la page d'essai est en ligne pour l'utilisateur ; `Done` quand le résultat de l'essai est écrit dans la partie fonctionnelle du ticket, que ce qui servira ensuite est noté dans sa partie technique, et que la page est retirée. La branche est alors supprimée (locale et distante).

## PR extérieure
Une PR extérieure (autre auteur, fork) n'est jamais fusionnée telle quelle. Si son contenu est retenu, Claude le reprend sur une branche de ticket du dépôt, et le cycle normal s'applique.
Les commits du dépôt portent l'identité git locale `Rick-dev`, même auteur que le compte GitHub `remi-leconte` : une contribution extérieure se reconnaît à l'auteur de la PR ou à un fork, pas au nom des commits.
