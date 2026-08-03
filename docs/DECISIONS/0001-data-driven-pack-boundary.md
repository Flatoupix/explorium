# ADR-0001 — Frontière data-driven entre moteur et contenu

- Statut : Accepté
- Date : 2026-08-01
- Décideurs : produit et architecture Explorium

## Contexte

Explorium doit transformer des collections scientifiques ou culturelles en terrains de déduction. Le moteur ne doit faire aucune différence entre oiseaux, véhicules, planètes ou personnages.

Le risque principal d’un premier développement est de construire le moteur autour du premier pack : noms d’attributs connus, écrans spéciaux, règles de sélection thématiques ou accès direct à des fichiers intégrés. Cette facilité initiale empêcherait l’ajout de packs communautaires sans refonte.

## Forces de décision

- universalité du moteur ;
- ajout de collection sans changement de code ;
- futur outil de création et catalogue communautaire ;
- testabilité du contenu ;
- indépendance entre équipes produit, contenu et ingénierie ;
- fonctionnement hors ligne.

## Options examinées

### Contenu codé dans l’application

Chaque collection possède ses modèles, écrans et règles. Cette option est rapide pour une démonstration unique mais contredit directement le pilier Packs et multiplie la maintenance.

### Base de données interne commune sans unité de pack

Le contenu est data-driven, mais inséré par migrations applicatives. Cette solution sépare partiellement les données, toutefois chaque nouvelle collection exige encore une livraison du client et manque de provenance/version autonome.

### Packs autonomes derrière un contrat unique

Tous les contenus, y compris officiels et intégrés, passent par la même frontière installable et validable.

## Décision

Adopter les packs autonomes comme unique source de contenu thématique. Le moteur reçoit uniquement des projections génériques issues d’un pack validé.

Sont contenus dans le pack : manifeste, identité, collection, attributs, questions, cartes, textes, médias, licences et localisation.

Restent dans le moteur : familles génériques de valeurs, opérations autorisées, transitions de partie, règles de découverte, validation du contrat et composants génériques de rendu.

## Conséquences positives

- ajout d’un thème sans modification du moteur ;
- voie identique pour packs officiels et futurs packs communautaires ;
- validation et versionnage indépendants ;
- tests de contrat possibles ;
- désactivation isolée d’un pack défectueux ;
- travail éditorial découplé du cycle de compilation.

## Coûts et conséquences négatives

- le premier pack demande plus de conception ;
- un contrat trop pauvre peut limiter les auteurs ;
- un contrat trop riche peut devenir un langage difficile à sécuriser ;
- les diagnostics et migrations doivent exister tôt ;
- les équipes doivent résister aux exceptions rapides pour un thème.

## Garde-fous

- au moins deux packs pilotes de thèmes sensiblement différents avant gel de la première version ;
- recherche automatisée et revue empêchant les identifiants thématiques dans le domaine ;
- aucune branche conditionnelle fondée sur un identifiant de pack ;
- toute nouvelle capacité générique passe par une évolution de contrat ;
- une demande spécifique à un pack est résolue éditorialement ou refusée si elle change le gameplay.

## Cas qui ne violent pas la décision

- une collection choisit son image de couverture ;
- un pack déclare ses catégories de questions ;
- une fiche compose des blocs génériques dans un ordre propre ;
- une collection définit une taille de plateau parmi les valeurs supportées ;
- le catalogue signale qu’un pack est officiel à partir d’une provenance validée.

## Cas qui violent la décision

- « si le pack est Oiseaux, afficher habitat » dans le client ;
- une table interne avec les cartes du premier pack ;
- une réponse calculée à partir du texte de description ;
- un composant fourni sous forme de code par un pack ;
- une mise à jour de contenu nécessitant une nouvelle version du moteur sans évolution réelle du contrat.

## Conditions de réexamen

Réexaminer seulement si une exigence conforme à la vision ne peut être exprimée de manière sûre et générique. La réponse attendue est d’abord une évolution versionnée du contrat, pas l’abandon de la frontière.

## Documents liés

- [VISION.md](../VISION.md)
- [PACK_SYSTEM.md](../PACK_SYSTEM.md)
- [ARCHITECTURE.md](../ARCHITECTURE.md)
- [0002-versioned-declarative-pack-format.md](0002-versioned-declarative-pack-format.md)
