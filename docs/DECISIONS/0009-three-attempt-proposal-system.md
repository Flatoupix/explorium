# ADR-0009 — Trois tentatives de proposition

- Statut : Accepté
- Date : 2026-08-03
- Décideurs : produit et game design Explorium

## Contexte

La proposition initiale faisait d’une mauvaise identification une défaite immédiate. Le produit souhaite permettre de continuer tout en empêchant les propositions au hasard.

## Décision

Chaque joueur dispose de trois tentatives par partie.

- une proposition correcte termine la partie en victoire ;
- une proposition incorrecte consomme une tentative ;
- la carte proposée est éliminée ;
- en Solo, la déduction continue immédiatement ;
- en local, la mauvaise proposition termine le tour ;
- la troisième mauvaise proposition termine la partie en défaite.

Les tentatives sont locales à une partie et ne constituent ni monnaie, ni vie persistante, ni mécanisme économique.

## Motivation

- réduire la frustration d’une erreur unique ;
- conserver un coût réel à la proposition ;
- empêcher un balayage illimité des cartes ;
- employer une règle compréhensible dans les deux modes ;
- rendre le nombre restant visible et prévisible.

## Conséquences

- la proposition ne termine plus toujours la manche ;
- les états de jeu enregistrent le nombre d’erreurs par joueur ;
- l’interface montre les tentatives restantes ;
- une carte proposée à tort est désormais une information certaine ;
- le mode local doit distinguer fin de tour et fin de partie ;
- les anciens critères d’acceptation « mauvaise proposition = défaite immédiate » sont remplacés.

## Garde-fous

- confirmation avant chaque proposition ;
- aucune récupération de tentative pendant la partie ;
- aucune récompense ou achat de tentative ;
- transaction atomique entre proposition incorrecte, décrément et élimination ;
- reprise Solo idempotente sans double décrément.

## Documents liés

- [MVP_SCOPE.md](../MVP_SCOPE.md)
- [GAMEPLAY.md](../GAMEPLAY.md)
- [SOLO_MODE.md](../SOLO_MODE.md)
- [LOCAL_MULTIPLAYER.md](../LOCAL_MULTIPLAYER.md)
