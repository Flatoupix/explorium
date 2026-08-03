# Spécification du gameplay universel

## Statut et portée

- Statut : validé le 2026-08-03
- Portée : règles communes à tous les modes et à tous les packs
- Ne couvre pas : contenu documentaire, distribution communautaire, mode en ligne

## Intention

Le gameplay d’Explorium doit créer une satisfaction de déduction avec le moins de règles possible. Le joueur voit un ensemble de cartes candidates, pose une question à propos d’un attribut visible ou compréhensible, reçoit une réponse exacte, puis réduit le champ des possibles avant de proposer une carte.

Le moteur est déterministe : une même carte secrète et une même question produisent toujours la même réponse pour une même version de pack.

## Vocabulaire canonique

| Terme | Définition |
|---|---|
| Collection | Ensemble éditorial présenté au joueur, fourni par un pack. |
| Pack | Unité installable contenant métadonnées, règles de déduction, cartes et médias. |
| Carte | Élément identifiable d’une collection, avec une partie gameplay et une partie découverte séparées. |
| Plateau | Sous-ensemble de cartes candidates utilisé pendant une partie. |
| Carte secrète | Carte que le joueur doit identifier. |
| Attribut | Donnée structurée d’une carte utilisable uniquement par le gameplay. |
| Question | Formulation locale et lisible associée à un attribut et à une opération autorisée. |
| Réponse | Résultat déterministe d’une question pour la carte secrète. |
| Candidate active | Carte encore compatible avec toutes les réponses reçues. |
| Carte éliminée | Carte incompatible avec au moins une réponse reçue. |
| Proposition | Choix volontaire d’une carte comme réponse finale. |
| Manche | Séquence allant de la création du plateau à sa résolution. |

## Invariants

1. Une partie se joue dans une seule collection et avec une seule version cohérente de pack.
2. La carte secrète appartient au plateau initial.
3. Seuls les attributs de gameplay participent aux réponses et aux éliminations.
4. Les descriptions, anecdotes, liens, sons et galeries ne sont jamais interrogés par le moteur.
5. Une question disponible est définie par le pack, pas par une condition spécifique codée dans le moteur.
6. Une réponse ne dépend ni du réseau, ni d’une IA, ni d’une interprétation de texte libre.
7. Une carte éliminée reste visible comme telle afin que le joueur perçoive son raisonnement.
8. Le joueur choisit explicitement quand faire une proposition finale.
9. La fin d’une partie est irréversible ; une revanche crée une nouvelle partie.
10. Les règles fondamentales restent les mêmes quel que soit le thème.

## Composition du plateau

### Taille de référence

Le plateau de référence du MVP contient 24 cartes, taille assez grande pour permettre plusieurs décisions tout en restant lisible sur téléphone et tablette Android en portrait. Pour rendre le moteur compatible avec des petits packs et des contraintes d’accessibilité, une collection peut déclarer des tailles de plateau autorisées.

Règles :

- minimum jouable : 12 cartes éligibles ;
- taille recommandée : 24 cartes ;
- la taille sélectionnée doit être supportée par le pack et l’appareil ;
- toutes les cartes du plateau doivent être actives, compatibles et disposer de leur visuel de gameplay requis ;
- un pack contenant moins de 12 cartes éligibles est consultable après installation mais non jouable ;
- le joueur n’a pas à régler la taille dans le parcours MVP standard ; le moteur choisit la plus grande taille recommandée qui reste jouable et lisible.

Ces seuils sont validés pour le MVP. Une modification ultérieure exige une nouvelle décision produit.

### Sélection des cartes

Le moteur sélectionne le plateau parmi les cartes éligibles de la collection. La sélection doit :

- éviter les doublons ;
- être reproductible à partir de l’état sauvegardé d’une partie ;
- ne pas favoriser une carte parce qu’elle est découverte ou non ;
- garantir que la carte secrète appartient au plateau ;
- éviter un plateau insoluble selon les règles de validation du pack.

Le moteur peut favoriser une variété de cartes au fil des parties, mais cette politique ne doit pas révéler la carte secrète ni promettre une nouvelle carte à chaque partie.

## Système de questions

### Choix structuré pour le MVP

Le joueur choisit une question dans un catalogue généré à partir des définitions d’attributs du pack. Il ne saisit pas de texte libre.

Ce choix protège :

- la compréhension des réponses ;
- la détermination exacte des éliminations ;
- le fonctionnement hors ligne ;
- la localisation ;
- l’accessibilité ;
- l’indépendance vis-à-vis d’un service d’IA ;
- la sécurité des futurs packs communautaires.

Le langage naturel libre est explicitement hors MVP.

### Familles d’attributs supportées

Le contrat générique accepte les familles suivantes :

| Famille | Exemple conceptuel | Questions autorisées dans le MVP |
|---|---|---|
| Oui/non | « vole » | « Est-ce qu’il/elle vole ? » |
| Choix unique | « couleur dominante = rouge » | « Est-ce que sa couleur dominante est rouge ? » |
| Choix multiple | « couleurs = rouge, noir » | « Est-ce qu’il/elle comporte du rouge ? » |
| Nombre ordonné | « nombre de roues = 4 » | égal, inférieur ou égal, supérieur ou égal si le pack les autorise |
| Catégorie ordonnée | « taille = grande » | égal, au plus, au moins si l’ordre est déclaré |

Une famille n’implique pas que toutes ses opérations soient exposées. Le pack publie seulement les formulations jugées pertinentes et sûres.

### Formulation

Chaque question possède :

- un identifiant stable ;
- un libellé localisé ;
- un attribut ciblé ;
- une opération autorisée ;
- une valeur ciblée lorsque nécessaire ;
- une réponse attendue parmi un ensemble défini ;
- des règles d’affichage facultatives, par exemple une catégorie de regroupement.

Le moteur manipule les identifiants et opérations. Il n’analyse jamais la grammaire du libellé.

### Réponses

Pour le MVP, une question affichée en partie doit conduire à « Oui » ou « Non ». Une valeur d’attribut absente ne doit jamais être interprétée silencieusement comme « Non ».

Un pack valide doit donc soit :

- renseigner l’attribut pour toutes les cartes éligibles ;
- définir une valeur explicite signifiant « non applicable » et ne générer que des questions dont la réponse reste binaire ;
- exclure la question du gameplay lorsque la donnée n’est pas suffisamment complète.

Une réponse « Inconnu » est utile aux outils de validation futurs, mais n’est pas autorisée dans une partie MVP, car elle affaiblit l’élimination et complexifie inutilement les règles.

### Disponibilité et classement des questions

Le catalogue n’affiche que les questions :

- compatibles avec la version du pack ;
- valides pour toutes les cartes encore concernées ;
- capables de distinguer au moins deux candidates actives ;
- non posées, sauf si la répétition est nécessaire pour l’accessibilité ou la compréhension.

Le moteur peut proposer une recherche ou des catégories lorsque le catalogue est long. Il ne classe pas automatiquement la « meilleure question » au-dessus des autres dans le MVP, car cela guiderait excessivement la déduction. Un ordre éditorial stable fourni par le pack est préféré.

## Élimination

Après chaque réponse, le moteur compare la réponse obtenue à celle que chaque candidate aurait produite :

- les cartes compatibles restent actives ;
- les cartes incompatibles deviennent éliminées ;
- la carte secrète reste nécessairement active ;
- le nombre de cartes éliminées est communiqué par une animation courte et compréhensible.

En Solo, l’élimination consécutive à une réponse est automatique. Le choix stratégique porte sur la question, pas sur une manipulation répétitive de cartes.

En Deux Joueurs Local, le moteur calcule et affiche la réponse officielle, mais le joueur élimine manuellement les cartes de son propre plateau. Il peut donc restaurer une élimination manuelle faite par erreur. L’historique des questions et réponses reste la source permettant de vérifier son raisonnement.

Dans les deux modes, une carte proposée à tort est éliminée automatiquement, puisque la proposition incorrecte constitue une information certaine. Une carte éliminée peut rester visuellement consultable pendant la partie, mais aucune fiche documentaire complète n’est accessible depuis le plateau.

## Proposition finale

Le joueur peut sélectionner une candidate active et choisir « Proposer cette carte ». Une confirmation protège contre les erreurs de toucher, surtout lorsque plusieurs candidates restent actives.

Chaque joueur ou partie Solo dispose de trois tentatives de proposition. Règles communes :

- une carte éliminée ne peut pas être proposée sans annuler d’abord la sélection ; aucune restauration de logique n’est prévue ;
- une proposition correcte met fin à la manche ;
- une proposition incorrecte consomme une tentative et élimine la carte proposée ;
- la troisième proposition incorrecte met fin à la manche en défaite ;
- le moteur compare les identifiants stables, jamais les noms affichés ;
- la conséquence d’une proposition correcte ou incorrecte dépend du mode ;
- une défaite ne révèle jamais la carte secrète dans le MVP.

## Conditions de fin

Une manche se termine lorsque :

- le joueur fait une proposition correcte ;
- le joueur consomme sa troisième tentative sur une proposition incorrecte ;
- l’application détecte une partie sauvegardée irrécupérable et l’annule explicitement ;
- le joueur abandonne après confirmation.

Atteindre une seule candidate active ne valide pas automatiquement la victoire. L’interface invite le joueur à la proposer, afin de préserver l’acte de déduction.

Il n’y a ni chronomètre, ni score, ni limite de questions dans le MVP. Les trois tentatives sont une limite de partie, jamais une monnaie ou une ressource persistante.

## États communs d’une manche

| État | Description | Sorties autorisées |
|---|---|---|
| Préparation | Chargement et validation de la collection | prêt, erreur explicite |
| Observation | Plateau visible, aucune action en cours | ouvrir les questions, sélectionner une carte, abandonner |
| Choix de question | Catalogue visible | poser, fermer |
| Résolution de question | Calcul et animation de réponse | retour à observation |
| Confirmation de proposition | Carte sélectionnée | confirmer, annuler |
| Résolution de proposition | Comparaison, décrément éventuel et élimination | observation, changement de tour, victoire ou défaite |
| Résolution finale | Enregistrement du résultat sans révélation en cas de défaite | victoire ou défaite |
| Terminée | Résultat enregistré | fiche si autorisée, revanche, collection, accueil |
| Suspendue | État sauvegardé hors écran | reprendre ou abandonner |

Les transitions propres au solo et au multijoueur sont détaillées dans leurs documents respectifs.

## Lisibilité et information visible

Pendant la partie, une carte montre seulement les éléments nécessaires à l’identification et à la comparaison :

- visuel principal de gameplay ;
- nom toujours visible ;
- état active, sélectionnée ou éliminée ;
- indicateur accessible qui ne repose pas uniquement sur la couleur.

Les fiches détaillées, anecdotes, galeries, sons documentaires et liens sont absents du flux de partie.

Le nom est toujours visible dans toutes les collections du MVP. Il ne constitue pas un paramètre de pack : Explorium n’est pas un test de reconnaissance.

## Équité et qualité d’un pack

Un pack jouable doit permettre de distinguer chaque paire de cartes susceptible d’apparaître ensemble. Deux cartes aux signatures de gameplay strictement identiques ne peuvent pas coexister sur un même plateau, sauf si une règle déclarative fournit une question discriminante supplémentaire.

La validation calcule au minimum :

- complétude des attributs utilisés ;
- unicité des identifiants ;
- absence de questions sans pouvoir discriminant ;
- possibilité de distinguer toute paire éligible ;
- présence des médias requis ;
- cohérence entre valeurs et opérations ;
- qualité indicative de la distribution des réponses.

Un déséquilibre — par exemple une question vraie pour une seule carte — n’est pas toujours invalide, mais doit être signalé à l’auteur. Le moteur garantit la jouabilité ; l’outil éditorial futur aidera à garantir l’intérêt.

## Aléatoire et reproductibilité

L’aléatoire intervient uniquement dans la composition du plateau et le choix secret. Il n’intervient jamais dans une réponse.

Une partie sauvegardée conserve suffisamment d’information pour reconstruire exactement :

- la version du pack ;
- les cartes du plateau ;
- la carte secrète de manière protégée par l’interface ;
- l’ordre ou la graine de sélection si nécessaire ;
- les questions et réponses ;
- les cartes éliminées ;
- les tentatives restantes ;
- l’état courant.

L’objectif n’est pas de fournir une sécurité cryptographique contre le propriétaire de l’appareil, mais d’éviter toute révélation accidentelle dans l’usage normal.

## Abandon, interruption et reprise

En solo, quitter une partie active la suspend automatiquement. Une seule partie solo active par collection est nécessaire au MVP ; le joueur peut la reprendre ou l’abandonner.

En multijoueur local, une interruption ou fermeture termine la partie sans sauvegarde reprenable et sans découverte. La reprise du mode local est hors MVP.

Une mise à jour ou suppression de pack ne doit pas corrompre silencieusement une partie. Les stratégies de compatibilité sont définies dans [PACK_SYSTEM.md](PACK_SYSTEM.md).

## Accessibilité du gameplay

- aucun état ne dépend uniquement d’une couleur ;
- les cartes supportent les tailles de texte sans masquer l’action principale ;
- les réponses sont annoncées aux technologies d’assistance ;
- les animations d’élimination respectent la préférence de réduction des mouvements ;
- les zones tactiles suivent les recommandations de la plateforme ;
- le plateau conserve un mode de consultation agrandie ;
- les sons et vibrations sont des renforcements optionnels, jamais la seule source d’information.

## Cas d’erreur

| Situation | Comportement attendu |
|---|---|
| Pack invalide avant partie | Empêcher le lancement et expliquer l’action possible. |
| Média d’une carte indisponible | Utiliser un substitut visuel si la carte reste identifiable, sinon rendre la carte inéligible. |
| Question incohérente détectée en cours de partie | Ne pas inventer de réponse ; suspendre et signaler la partie comme incompatible. |
| État sauvegardé incomplet | Proposer d’abandonner la partie sans toucher à la collection acquise. |
| Mise à jour de pack incompatible | Conserver la version nécessaire ou demander de terminer/abandonner avant migration. |
| Une seule candidate subsiste | Inviter à proposer, sans victoire automatique. |

## Critères d’acceptation transverses

- Le même moteur exécute deux packs de thèmes différents sans branche conditionnelle liée à leur contenu.
- Toute réponse affichée peut être expliquée par un attribut, une opération et une valeur du pack.
- Aucune donnée documentaire ne modifie une élimination.
- En Solo, après chaque question, l’ensemble actif correspond exactement aux cartes compatibles avec tout l’historique.
- Une partie Solo peut être suspendue et restaurée sans modifier son résultat.
- La reprise concerne le Solo ; le mode local se termine lors d’une interruption.
- Un plateau impossible à résoudre est refusé avant le début.
- Le joueur reste responsable de la proposition finale.
- Une proposition incorrecte consomme exactement une tentative ; la troisième termine la partie sans révéler le secret.

## Documents associés

- [SOLO_MODE.md](SOLO_MODE.md)
- [LOCAL_MULTIPLAYER.md](LOCAL_MULTIPLAYER.md)
- [CARD_MODEL.md](CARD_MODEL.md)
- [PACK_SYSTEM.md](PACK_SYSTEM.md)
- [DISCOVERY_SYSTEM.md](DISCOVERY_SYSTEM.md)
