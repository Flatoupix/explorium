# Spécification du mode Solo

## Objectif

Le mode Solo est la boucle principale du MVP. Il doit permettre de lancer rapidement une partie, exercer une déduction claire et transformer une première victoire sur la carte secrète en découverte permanente. Une défaite conserve entièrement le mystère.

Le mode ne mesure pas les connaissances préalables du joueur. Toutes les informations nécessaires au raisonnement se trouvent dans le plateau, les questions disponibles et les réponses.

## Préconditions

Une partie solo peut démarrer si :

- le pack et sa collection sont installés et compatibles ;
- au moins 12 cartes sont éligibles ;
- le pack passe les validations de jouabilité ;
- les médias de gameplay requis sont disponibles ;
- aucune migration de pack n’est en attente ;
- une partie suspendue éventuelle a été reprise ou abandonnée.

La connexion réseau, un compte ou une progression préalable ne sont jamais requis.

## Parcours nominal

### 1. Choix de la collection

Depuis l’accueil ou la liste des collections, le joueur voit au minimum : titre, visuel, progression découverte, disponibilité et action de jeu. Il ouvre une collection puis choisit « Jouer en solo ».

### 2. Préparation

Le moteur :

- fige la version du pack pour la durée de la partie ;
- choisit le sous-ensemble de cartes ;
- choisit la carte secrète parmi ce sous-ensemble ;
- initialise toutes les cartes comme candidates actives ;
- enregistre un état reprenable avant l’affichage du plateau.

Le choix de la carte secrète n’est pas limité aux cartes non découvertes. Le produit ne promet donc pas une nouvelle découverte à chaque victoire. Ce principe protège le caractère authentique de la collection et évite de révéler indirectement les cartes restantes.

Une politique de variété peut réduire les répétitions récentes sans exclure définitivement une carte déjà vue.

### 3. Observation

Le plateau apparaît avec une invitation courte : observer, puis poser une question. Un tutoriel contextuel peut accompagner la toute première partie, mais ne constitue pas un écran de cours obligatoire.

### 4. Question

Le joueur ouvre le catalogue, choisit une question disponible et la confirme. Le moteur affiche la réponse « Oui » ou « Non », puis élimine automatiquement les cartes incompatibles.

Le résultat doit rendre clair :

- la question posée ;
- la réponse ;
- le nombre de cartes éliminées ;
- le nombre de candidates restantes.

Le joueur peut consulter l’historique des questions sans quitter la partie.

### 5. Répétition

Le joueur observe le nouveau plateau et pose d’autres questions. Aucun score d’optimalité n’est présenté dans le MVP. Une question peu efficace reste un choix valide et ne déclenche pas de jugement.

### 6. Proposition

Le joueur sélectionne une carte active. Une vue agrandie peut confirmer son choix. L’action « Proposer cette carte » ouvre une confirmation indiquant que la proposition consomme l’une des trois tentatives si elle est incorrecte.

### 7. Résolution

Le moteur compare l’identifiant de la proposition à celui de la carte secrète.

- Correct : victoire.
- Incorrect avec une ou deux erreurs cumulées : la tentative est consommée, la carte proposée est éliminée et la partie continue.
- Incorrect à la troisième erreur : défaite sans révélation de la carte secrète.

Le nombre de tentatives restantes est visible. Une revanche réinitialise les trois tentatives dans une nouvelle partie.

### 8. Découverte et sortie

Après une victoire :

- si la carte était inconnue, elle est ajoutée à la collection personnelle et l’écran « Nouvelle découverte » est présenté ;
- si elle était déjà connue, l’écran de victoire la présente comme « Retrouvée » sans simuler un nouveau déblocage ;
- le joueur peut ouvrir la fiche, rejouer ou revenir à la collection.

Après une défaite :

- aucune nouvelle carte n’est débloquée ;
- la carte secrète, son nom, son image et sa fiche restent cachés, même si cette identité avait déjà été découverte dans une autre partie ;
- les actions principales sont « Rejouer » et « Retour à la collection ».

Cette règle rend la découverte dépendante d’une identification correcte et transforme le mystère conservé en invitation à rejouer.

## États spécifiques

| État | Donnée importante | Transition principale |
|---|---|---|
| Initialisation | pack figé, plateau, secret | vers observation |
| Tour de déduction | candidates et historique | question ou proposition |
| Réponse en cours | question choisie | élimination puis tour |
| Proposition en attente | carte proposée et tentatives restantes | annulation ou résolution |
| Proposition incorrecte | tentative consommée, carte éliminée | retour au tour ou défaite à la troisième erreur |
| Victoire nouvelle | carte encore inconnue avant résolution | transaction de découverte |
| Victoire connue | carte déjà découverte | résultat sans nouvelle progression |
| Défaite | troisième mauvaise proposition | résolution sans révélation ni déblocage |
| Suspendue | instantané complet | reprise ou abandon |
| Abandonnée | aucune résolution | suppression de la partie active |

## Transaction de victoire

La fin correcte d’une partie et le déblocage doivent être enregistrés comme une seule opération logique. Le système doit empêcher :

- une victoire enregistrée sans la découverte correspondante ;
- une même victoire comptée deux fois après fermeture brutale ;
- une carte ajoutée à la collection après une proposition incorrecte ;
- une tentative consommée deux fois après restauration ;
- une progression partielle si l’écran de découverte n’a pas encore été affiché.

L’écran est une conséquence de l’état enregistré, pas la source du déblocage. Si l’application se ferme juste après la bonne proposition, elle doit reprendre sur le résultat et préserver la carte débloquée.

## Sélection et variété

Le MVP conserve une sélection simple et explicable :

- toutes les cartes éligibles ont une chance d’apparaître ;
- la découverte préalable ne change pas les règles d’une carte ;
- un historique local limité peut éviter que la même carte soit secrète lors de deux parties consécutives, si le nombre de cartes le permet ;
- le moteur ne garantit ni ordre de découverte, ni complétion en un nombre fixe de parties ;
- aucune « rareté » n’est exposée au joueur.

Une option future pourrait proposer un mode favorisant les inconnues. Elle est hors MVP car elle réduirait l’incertitude et pourrait transformer la collection en parcours mécanique.

## Première partie et aide

La première partie peut utiliser des indications superposées et non bloquantes :

1. « Observe les cartes » ;
2. « Choisis une question » ;
3. après réponse, « Les cartes incompatibles sont éliminées » ;
4. quand peu de cartes restent, « Sélectionne une carte quand tu veux proposer ».

Le tutoriel :

- ne dépend d’aucun thème ;
- peut être ignoré ;
- ne choisit jamais la question à la place du joueur ;
- ne revient pas après avoir été terminé, sauf depuis une aide volontaire.

## Interruption et reprise

L’état est sauvegardé après chaque transition stable : création du plateau, réponse appliquée, proposition incorrecte avec décrément et élimination, annulation de proposition et résolution finale.

Au retour :

- si le pack compatible est disponible, la partie reprend sur le plateau exact ;
- si le pack a été retiré, l’application explique que la partie ne peut pas reprendre et propose son abandon ;
- si une mise à jour compatible existe, la partie utilise néanmoins la version ou l’instantané figé prévu par l’architecture ;
- abandonner n’ajoute ni victoire, ni défaite, ni découverte.

## Cas limites

### Le joueur pose une question qui n’élimine rien

La question n’aurait normalement pas dû être proposée si elle n’avait aucun pouvoir discriminant parmi les candidates. Si une réponse élimine zéro carte malgré la validation, le jeu affiche simplement le résultat et consigne l’anomalie localement ; il ne modifie pas la réponse.

### Une seule carte reste

Le jeu met cette carte en valeur et invite à la proposer. Il ne conclut pas automatiquement.

### La proposition est déclenchée involontairement

Une confirmation explicite permet de revenir au plateau sans conséquence.

### Une proposition est incorrecte

Le décrément de tentative et l’élimination de la carte proposée sont enregistrés comme une seule transaction. Si l’application se ferme pendant l’animation, la reprise montre le nouvel état une seule fois.

### Le média principal devient illisible

La partie utilise le substitut déjà validé. Si la carte n’est plus identifiable, la partie est suspendue comme incompatible plutôt que résolue artificiellement.

### La carte a été découverte sur un autre résultat restauré

Le déblocage est idempotent : la carte reste découverte une seule fois et la progression totale ne double pas.

## Données locales produites

Le mode Solo produit uniquement les données nécessaires :

- partie active ou terminée ;
- identifiants de pack, collection et version ;
- composition du plateau et secret protégé de l’affichage ;
- historique des questions et réponses ;
- état des candidates ;
- nombre de tentatives restantes ;
- résultat ;
- horodatage local à des fins d’ordre et de reprise ;
- événement de découverte éventuel.

Les statistiques détaillées, séries de victoires, scores et classements sont hors MVP.

## Critères d’acceptation

- Une partie complète fonctionne sans réseau.
- Le secret ne s’affiche jamais avant la résolution dans le parcours normal.
- Poser une question applique exactement les éliminations définies par le gameplay universel.
- Une bonne proposition termine la partie en victoire.
- Une mauvaise proposition consomme une tentative et élimine la carte ; la troisième termine la partie en défaite.
- Seule une victoire débloque une carte nouvelle.
- Une carte déjà découverte n’augmente pas le compteur.
- Une fermeture après la proposition correcte ne perd ni ne duplique la découverte.
- Une défaite ne révèle ni l’identité, ni l’image, ni la fiche de la carte secrète.
- Une seule candidate restante exige toujours une proposition volontaire.
- Le joueur peut reprendre ou abandonner une partie suspendue.

## Dépendances documentaires

- Règles communes : [GAMEPLAY.md](GAMEPLAY.md)
- Déblocage : [DISCOVERY_SYSTEM.md](DISCOVERY_SYSTEM.md)
- Progression : [COLLECTION_SYSTEM.md](COLLECTION_SYSTEM.md)
- Expérience des écrans : [UI_UX.md](UI_UX.md)
