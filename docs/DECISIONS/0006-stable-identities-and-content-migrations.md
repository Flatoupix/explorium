# ADR-0006 — Identités stables et migrations explicites de contenu

- Statut : Accepté
- Date : 2026-08-01
- Décideurs : architecture, produit et chaîne éditoriale Explorium

## Contexte

Une collection évolue : correction de nom, traduction, nouvelle image, ajout de cartes, fusion taxonomique, retrait légal ou réorganisation éditoriale. La bibliothèque personnelle doit conserver ce que le joueur a découvert sans confondre des éléments différents.

Des identifiants dérivés des noms ou positions casseraient dès une traduction ou un changement d’ordre.

## Forces de décision

- durabilité de la collection ;
- mises à jour de packs ;
- auteurs multiples ;
- fonctionnement hors ligne ;
- future synchronisation ;
- auditabilité des transformations ;
- absence d’heuristique silencieuse.

## Options examinées

### Identifiant dérivé du nom

Simple pour l’auteur, mais instable avec renommages, accents, langues et homonymes. Rejeté.

### Position dans la collection

Compacte, mais toute insertion ou réorganisation change l’identité. Rejetée.

### Recherche heuristique à la mise à jour

Comparer noms ou images pourrait proposer une correspondance, mais ne peut garantir l’identité. Acceptable comme aide d’outil, jamais comme migration automatique du produit.

### Identifiants opaques stables et table de migration

Demande une discipline éditoriale mais préserve précisément les découvertes. Retenu.

## Décision

Chaque autorité, pack, collection, carte, attribut, question et média possède un identifiant stable dans son espace.

Règles :

- l’identifiant n’est pas localisé ;
- le renommage ne le change pas ;
- la suppression ne le libère pas ;
- une nouvelle entité reçoit un nouvel identifiant ;
- toute continuité non triviale est déclarée dans une migration versionnée ;
- une migration appliquée est enregistrée et idempotente.

L’identité globale d’une carte inclut l’autorité, le pack, la collection et la carte. La version décrit son état éditorial, pas une autre identité.

## Types de changement

### Correction ou traduction

Aucune migration d’identité. La progression continue.

### Ajout

Nouvelle identité inconnue ; total actif augmenté.

### Retrait

Identité conservée dans l’historique ; carte absente des nouveaux plateaux. Fiche archivée si les ressources restent licites et disponibles.

### Remplacement réel

Nouvelle identité. L’ancienne découverte n’est pas transférée automatiquement, sauf décision éditoriale explicite démontrant une continuité.

### Fusion

Plusieurs anciennes identités peuvent pointer vers une cible. La cible est découverte si au moins une source l’était. Elle ne compte qu’une fois.

### Scission

Une ancienne identité ne débloque pas automatiquement toutes les nouvelles. Au plus une continuité peut être déclarée ; les autres commencent inconnues, ou l’ancienne reste archivée sans héritier.

### Déplacement entre collections ou autorités

Considéré comme changement d’identité. Une migration explicite doit vérifier les droits et l’intention, car l’espace éditorial change.

## Conséquences positives

- progression robuste aux traductions ;
- migrations auditables ;
- coexistence de packs d’auteurs différents ;
- future synchronisation possible par identité ;
- résultats de partie reliés à un contenu précis ;
- archives conservables sans confusion.

## Coûts et conséquences négatives

- gouvernance d’identifiants ;
- outils d’auteur nécessaires pour éviter les erreurs ;
- stockage d’orphelins et archives ;
- cas de scission qui exigent une décision humaine ;
- migrations à tester sur plusieurs versions.

## Garde-fous

- le validateur signale un identifiant disparu sans politique ;
- un aperçu montre l’impact sur découvertes et totaux ;
- l’activation est atomique ;
- l’ancienne version reste disponible jusqu’au succès ;
- les migrations ambiguës bloquent l’activation plutôt que deviner ;
- le moteur compare des identifiants, jamais des libellés.

## Tests de validation

- renommage dans plusieurs langues ;
- ajout et retrait ;
- fusion de deux cartes toutes deux découvertes ;
- fusion lorsqu’une seule est découverte ;
- scission sans héritier ;
- application répétée de la même migration ;
- retour après interruption ;
- collision entre packs de deux autorités.

## Conditions de réexamen

La structure globale d’autorité pourra être précisée lors de la communauté. Le principe d’identité stable ne doit pas être abandonné ; toute évolution doit fournir une migration des identités locales existantes.

## Documents liés

- [PACK_SYSTEM.md](../PACK_SYSTEM.md)
- [CARD_MODEL.md](../CARD_MODEL.md)
- [COLLECTION_SYSTEM.md](../COLLECTION_SYSTEM.md)
- [0004-local-first-persistence.md](0004-local-first-persistence.md)
