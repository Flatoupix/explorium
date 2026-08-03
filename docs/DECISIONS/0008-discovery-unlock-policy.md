# ADR-0008 — Politique de déblocage des découvertes

- Statut : Accepté, amendé par ADR-0009
- Date : 2026-08-01
- Décideurs : produit et game design Explorium

## Contexte

Le PRD précise qu’en solo une victoire peut produire une nouvelle découverte. Il ne détaille pas le comportement après une défaite, pour une carte déjà connue ou en multijoueur local.

La politique doit préserver le lien entre déduction réussie et collection sans rendre les défaites opaques ni créer une économie artificielle.

## Forces de décision

- la collection représente des connaissances découvertes ;
- la victoire reste gratifiante ;
- la défaite reste compréhensible ;
- le contenu documentaire est séparé du gameplay ;
- absence de monnaie, rareté ou doublons ;
- mode local sans profils.

## Options examinées

### Débloquer toute carte révélée

Simple et généreux, mais une défaite ou une simple présence sur le plateau suffirait. La déduction correcte perdrait son rôle dans la collection. Rejeté.

### Débloquer uniquement en solo

Conforme à la règle explicite minimale, mais le mode local ne contribuerait jamais à la découverte malgré une identification réelle. Possible mais moins cohérent avec la boucle de plateforme.

### Débloquer après toute victoire de match

Une mauvaise proposition adverse donnerait une carte au gagnant sans identification. Rejeté.

### Débloquer après toute identification correcte

Règle unique en solo et local : le joueur ou l’installation a effectivement identifié le secret. Retenu.

## Décision

Une carte est débloquée si et seulement si :

- une proposition finale correcte l’identifie ;
- la partie est valide et se termine normalement ;
- l’identité n’est pas déjà découverte.

Application :

- victoire solo correcte : déblocage ;
- victoire solo sur carte connue : aucun changement ;
- défaite solo après trois erreurs : secret entièrement conservé, sans nom, visuel ni fiche ;
- proposition correcte en local : carte adverse débloquée dans la bibliothèque d’installation ;
- victoire locale causée par mauvaise proposition adverse : aucun déblocage ;
- abandon ou erreur technique : aucun déblocage.

## Pourquoi conserver le mystère après défaite

La validation produit privilégie le désir de rejouer : une défaite ne montre ni le nom ni le visuel du secret. La fiche complète et l’identité restent la récompense d’une identification correcte.

## Pourquoi la bibliothèque appartient à l’installation

Le MVP n’a pas de compte ni profil. Attribuer la découverte à « Joueur 1 » ou « Joueur 2 » créerait implicitement des profils, leurs sélections et leurs migrations. La progression commune est une limite assumée et expliquée.

## Conséquences positives

- règle cohérente entre modes ;
- lien direct entre déduction et collection ;
- aucune récompense pour victoire par défaut ;
- mystère préservé après défaite ;
- pas de monnaie de doublon ;
- transaction idempotente simple.

## Coûts et conséquences négatives

- une personne en local ne possède pas une bibliothèque distincte ;
- ne pas connaître la bonne carte après défaite peut frustrer certains joueurs ;
- compléter une collection nécessite des victoires ;
- une carte répétée ne donne pas de nouvelle récompense matérielle.

## Mesures d’accompagnement

- ton encourageant après défaite ;
- revanche immédiate ;
- célébration légère pour carte connue ;
- accès à la fiche si la carte avait été découverte auparavant ;
- aucune promesse de carte nouvelle à chaque partie ;
- progression numérique honnête.

## Tests de validation

- fermeture juste après bonne proposition ;
- traitement répété du même résultat ;
- victoire sur carte connue ;
- défaite sur carte inconnue sans révélation puis navigation interne ;
- victoire locale correcte ;
- victoire locale par erreur adverse ;
- pack retiré avant célébration ;
- migration d’identité après découverte.

## Conditions de réexamen

Réexaminer avec des données qualitatives si le verrouillage de fiche après défaite nuit fortement au plaisir. Toute alternative doit conserver une récompense distinctive à l’identification correcte et éviter de transformer la partie en simple mécanisme de révélation.

L’arrivée de comptes ou profils exigera une décision séparée sur l’attribution des découvertes locales historiques.

## Documents liés

- [DISCOVERY_SYSTEM.md](../DISCOVERY_SYSTEM.md)
- [COLLECTION_SYSTEM.md](../COLLECTION_SYSTEM.md)
- [SOLO_MODE.md](../SOLO_MODE.md)
- [LOCAL_MULTIPLAYER.md](../LOCAL_MULTIPLAYER.md)
