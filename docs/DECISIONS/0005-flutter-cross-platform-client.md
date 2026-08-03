# ADR-0005 — Flutter et Dart pour le client multiplateforme

- Statut : Accepté
- Date : 2026-08-01
- Décideurs : architecture Explorium
- Portée : client mobile MVP, sous réserve du jalon de faisabilité

## Contexte

Le MVP cible les téléphones et tablettes Android en portrait, avec une version iOS envisagée plus tard. Son interface combine grille de cartes, transitions d’élimination, contenu éditorial, audio facultatif, stockage local, accessibilité et cycle de vie sensible dans le mode appareil partagé.

L’équipe doit maintenir une logique de déduction identique sur les deux plateformes et éviter un moteur de jeu disproportionné.

## Forces de décision

- qualité Android immédiate et portabilité iOS future ;
- une base de logique partagée ;
- fluidité d’un plateau de 24 cartes ;
- accessibilité ;
- stockage et fonctionnement hors ligne ;
- maintenabilité ;
- maîtrise des animations ;
- capacité de l’équipe à livrer et diagnostiquer.

## Options examinées

### Clients natifs Swift et Kotlin

Avantages : intégration plateforme maximale, composants et accessibilité natifs, contrôle fin du cycle de vie.

Inconvénients : deux interfaces, deux implémentations d’adaptateurs et risque de divergence du moteur. Un noyau partagé ajouterait une troisième technologie ou une couche d’interopérabilité. Option viable si le framework partagé échoue aux prototypes.

### React Native

Avantages : écosystème JavaScript/TypeScript large, compétences répandues, intégration aux plateformes.

Inconvénients : davantage de dépendance à des ponts et bibliothèques pour stockage, médias et comportements de plateforme ; cohérence d’animations à vérifier. Option raisonnable mais non préférée ici.

### Flutter

Avantages : rendu cohérent, maîtrise des grilles et animations, base unique, outillage de test, logique Dart isolable du framework.

Inconvénients : taille du runtime, vigilance sur comportements natifs et accessibilité, dépendance à l’écosystème des plugins, compétences Dart nécessaires.

### Application web progressive

Avantages : distribution et partage simples, technologies web.

Inconvénients : stockage, médias hors ligne, cycle de vie, aperçus système et distribution mobile moins uniformes. Non retenue comme client principal.

### Moteur de jeu généraliste

Avantages : rendu et animation avancés.

Inconvénients : accessibilité, taille, navigation éditoriale et intégration mobile disproportionnées. Rejeté.

## Décision

Utiliser Flutter pour la présentation et les adaptateurs mobiles, avec logique de domaine et d’application écrite en Dart indépendant de Flutter.

Cette décision est conditionnelle : elle doit être confirmée en Phase 1 par des prototypes ciblés avant la construction de l’application.

## Conditions de confirmation

Le prototype doit démontrer sur un iPhone et un appareil Android de référence :

- plateau de 24 cartes et élimination fluides ;
- absence de surcharge mémoire lors du défilement et de l’ouverture de fiches ;
- lecteur d’écran correctement ordonné ;
- taille de texte dynamique exploitable ;
- réduction des mouvements ;
- masquage de l’aperçu en arrière-plan ;
- stockage transactionnel et reprise ;
- lecture audio sur action ;
- installation locale et résolution de médias versionnés.

La compétence de maintenance de l’équipe doit également être confirmée. Une technologie objectivement adaptée mais non maintenable par l’équipe n’est pas un bon choix.

## Structure imposée par la décision

- aucune référence Flutter dans le noyau de domaine ;
- navigation pilotée par les états applicatifs, surtout en multijoueur ;
- adaptateurs de plateforme isolés ;
- bibliothèques tierces entourées par des interfaces locales ;
- modèles de pack indépendants des widgets ;
- tests du moteur exécutables sans émulateur.

## Conséquences positives

- une implémentation cohérente du plateau ;
- logique et tests partagés ;
- vitesse d’itération Android et base partageable avec iOS ;
- animations contrôlées sans moteur de jeu ;
- réduction du risque de règles divergentes.

## Coûts et conséquences négatives

- dépendance à Flutter et Dart ;
- contrôle nécessaire de la qualité des plugins ;
- travail spécifique pour obtenir une expérience conforme à chaque plateforme ;
- risque de défauts d’accessibilité si le prototype est négligé ;
- éventuel besoin d’adaptateurs natifs pour certaines protections du mode local.

## Garde-fous de dépendances

Une bibliothèque externe est acceptée seulement si :

- elle répond à un besoin spécifié ;
- sa maintenance, licence et support plateforme sont satisfaisants ;
- elle peut être encapsulée ;
- elle ne reçoit pas de donnée sans finalité ;
- son remplacement n’oblige pas à réécrire le domaine.

Les choix précis de gestion d’état, navigation, accès SQLite et audio sont différés jusqu’au prototype et feront l’objet de décisions plus locales si nécessaire.

## Conditions de remplacement

Remplacer la décision avant construction si un critère bloquant de faisabilité échoue. L’alternative sera choisie entre React Native et clients natifs à partir des mesures, compétences et coûts observés. L’architecture logique et le contrat de pack doivent rester inchangés.

## Documents liés

- [ARCHITECTURE.md](../ARCHITECTURE.md)
- [UI_UX.md](../UI_UX.md)
- [ROADMAP.md](../ROADMAP.md)
