# ADR-0010 — Packs officiels certifiés uniquement au MVP

- Statut : Accepté
- Date : 2026-08-03
- Décideurs : produit, contenu et architecture Explorium

## Contexte

L’architecture prépare des packs communautaires, mais le produit considère leur ouverture prématurée avant la disponibilité d’outils de création, de validation, de modération et de gestion des droits.

## Décision

Le MVP installe et exécute uniquement des packs officiels dont la certification Explorium est vérifiable.

La certification lie :

- autorité ;
- identité stable ;
- version ;
- empreinte d’intégrité ;
- compatibilité du contrat ;
- provenance des médias ;
- résultat de validation.

Un pack non certifié, modifié après certification ou signé par une autorité inconnue est refusé.

## Progression

Une progression conservée après désinstallation est restaurée uniquement lorsqu’un pack certifié portant la même identité ou une migration certifiée est réinstallé.

Cette règle empêche un pack usurpé de récupérer les découvertes d’un contenu officiel.

## Conséquences

- pas d’import communautaire public au MVP ;
- une chaîne de signature et de vérification est nécessaire avant distribution ;
- les packs de développement utilisent une autorité explicitement séparée des packs de production ;
- l’architecture déclarative et le validateur restent réutilisables pour la communauté future ;
- la certification ne remplace pas l’audit éditorial, scientifique ou juridique.

## Conditions d’ouverture future

- outil de création ;
- validation accessible aux auteurs ;
- sandbox et quotas ;
- règles de droits ;
- identité des créateurs ;
- modération et signalement ;
- politique de signature et révocation ;
- expérience explicite pour contenu non officiel.

## Documents liés

- [MVP_SCOPE.md](../MVP_SCOPE.md)
- [PACK_SYSTEM.md](../PACK_SYSTEM.md)
- [0001-data-driven-pack-boundary.md](0001-data-driven-pack-boundary.md)
- [0002-versioned-declarative-pack-format.md](0002-versioned-declarative-pack-format.md)
