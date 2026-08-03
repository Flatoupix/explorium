# Spécification du mode Deux Joueurs Local

## Objectif

Le mode Deux Joueurs Local permet à deux personnes de jouer sur un seul téléphone ou une seule tablette Android, sans compte, réseau ni second appareil. Chaque joueur choisit secrètement une carte, puis tente d’identifier celle de l’autre en alternant les tours.

Le téléphone agit comme arbitre déterministe : il conserve les deux secrets, calcule les réponses à partir du pack et protège les informations entre les passages de main.

## Principes

1. Les deux joueurs utilisent la même collection, la même version de pack et le même plateau.
2. Chaque joueur possède une carte secrète distincte si le plateau le permet ; le MVP impose cette distinction.
3. Chaque joueur possède son propre état de déduction, son propre historique et trois tentatives.
4. À son tour, un joueur cherche la carte secrète de l’adversaire.
5. Le joueur actif pose oralement la question ; l’adversaire répond, puis l’application confirme la réponse officielle.
6. L’appareil est passé au moyen d’un écran de confidentialité à chaque changement de joueur.
7. Le premier joueur qui fait une proposition correcte gagne immédiatement.
8. Une proposition incorrecte consomme une tentative, élimine la carte proposée et termine le tour ; la troisième erreur fait perdre son auteur.
9. Il n’y a ni compte, ni score persistant, ni classement dans le MVP.

## Réponse hybride et interaction sociale

Une réponse uniquement manuelle introduirait des erreurs et débats sémantiques. Une réponse uniquement affichée par l’application réduirait l’interaction entre les joueurs.

Le MVP adopte donc un flux hybride : le joueur actif sélectionne la question, la pose à voix haute, écoute la réponse de l’adversaire, puis touche « Vérifier ». L’application affiche la réponse officielle calculée par le même moteur qu’en Solo. Le dialogue reste central et l’application demeure arbitre.

## Préconditions

- un pack jouable avec au moins 12 cartes éligibles ;
- deux joueurs présents autour du même appareil ;
- aucune autre partie locale active ; une interruption précédente est considérée comme un abandon ;
- disponibilité hors ligne complète du plateau et des questions.

## Configuration

### Choix de collection

Le créateur de la partie choisit une collection. Le MVP ne prévoit pas de vote, de handicap ni de réglage avancé.

### Identification des joueurs

Les noms par défaut sont « Joueur 1 » et « Joueur 2 ». Ils peuvent être personnalisés pour la partie uniquement. Ces noms :

- restent locaux ;
- ne créent pas de profil ;
- ne sont pas nécessaires à la progression ;
- sont supprimables avec l’historique de la partie.

### Plateau partagé

Le moteur compose un plateau unique. Les deux états de déduction partent de la même liste, ce qui garantit des conditions symétriques.

## Choix secret

Le choix se déroule en deux étapes protégées.

### Joueur 1

1. Un écran demande de donner le téléphone au Joueur 1 et de masquer l’écran aux autres.
2. Le Joueur 1 confirme qu’il est prêt.
3. Il voit le plateau, sélectionne sa carte secrète et confirme.
4. La carte disparaît derrière un écran de passage de main.

### Joueur 2

1. L’écran demande de donner le téléphone au Joueur 2.
2. Le Joueur 2 confirme qu’il est prêt.
3. Il choisit une carte parmi le même plateau ; la carte déjà choisie par le Joueur 1 ne lui est pas signalée visuellement, afin de ne pas divulguer le premier secret.
4. S’il choisit la même carte, le moteur demande discrètement un autre choix sans indiquer pourquoi au premier joueur. Le message visible par le Joueur 2 explique que les deux secrets doivent être différents.
5. Il confirme et ferme son écran.

L’ordre du premier tour est tiré de manière équitable et annoncé après que les deux secrets sont cachés. Une revanche alterne le premier joueur pour limiter l’avantage du départ.

## Déroulement d’un tour

### 1. Passage de main

L’écran indique uniquement le nom du prochain joueur. Aucune miniature du plateau, question précédente sensible ou carte secrète n’est visible. Le joueur confirme « Je suis prêt » après avoir reçu l’appareil.

### 2. Observation

Le joueur actif voit son propre plateau de déduction concernant le secret adverse. Il ne voit ni sa propre carte secrète en permanence, ni l’état de déduction de l’adversaire.

Une action protégée « Rappeler ma carte » peut révéler temporairement sa propre carte après une confirmation de confidentialité. Cette révélation ne modifie pas la partie et se referme sur un écran neutre.

### 3. Question ou proposition

Le joueur choisit :

- poser une question structurée ;
- sélectionner une candidate et faire une proposition finale.

### 4. Réponse et élimination manuelle

Pour une question, le joueur actif la pose oralement. L’adversaire répond, puis l’application évalue la carte secrète adverse et affiche « Oui » ou « Non » comme réponse officielle.

Le joueur actif élimine ensuite manuellement les cartes qu’il juge incompatibles. Il peut corriger une manipulation avant de terminer son tour. L’application conserve l’historique officiel mais ne remplace pas ce geste de déduction par une élimination automatique.

Le joueur confirme la fin de ses éliminations. L’écran neutre apparaît ensuite et le tour de l’autre joueur commence.

### 5. Proposition

Une proposition correcte termine immédiatement la partie avec la victoire du joueur actif.

Une proposition incorrecte consomme une tentative, élimine automatiquement la carte proposée sur le plateau du joueur actif et termine son tour. Si cette erreur est la troisième, la partie se termine avec la victoire de l’adversaire. La limite empêche les essais illimités sans sanctionner définitivement une seule erreur.

## Confidentialité sur appareil partagé

La confidentialité vise à empêcher les révélations accidentelles, non à résister à une inspection technique malveillante de l’appareil.

Règles d’interface :

- tout passage de joueur transite par un écran neutre ;
- les secrets ne figurent ni dans les notifications, ni dans les aperçus du sélecteur d’applications ;
- mettre l’application en arrière-plan masque immédiatement la partie ;
- revenir dans l’application exige de confirmer le joueur attendu ;
- aucune animation de transition ne laisse la carte précédente visible ;
- les technologies d’assistance ne doivent pas annoncer un secret sur l’écran neutre ;
- les captures et journaux applicatifs ne contiennent pas les noms de cartes secrètes lorsque cela peut être évité.

## États de partie

| État | Visibilité | Transition |
|---|---|---|
| Configuration | Commune | choix du plateau |
| Secret Joueur 1 | Privée J1 | confirmation puis écran neutre |
| Secret Joueur 2 | Privée J2 | confirmation puis tirage du départ |
| Passage vers J1/J2 | Neutre | confirmation du joueur attendu |
| Tour J1/J2 | Privée au joueur actif | question ou proposition |
| Réponse J1/J2 | Privée au joueur actif | éliminations manuelles puis passage |
| Rappel du secret | Privée au propriétaire | fermeture puis écran neutre |
| Proposition incorrecte | Privée au joueur actif | décrément, élimination, passage ou défaite |
| Résolution | Commune, sans révéler un secret non identifié | résultat |
| Terminée | Commune | revanche ou sortie |

Chaque transition vérifie le joueur attendu et l’existence des deux secrets. Une transition invalide bloque l’action plutôt que d’exposer un état partiel.

## Victoire, mystère et découverte

À la fin :

- le gagnant et la cause de la fin sont annoncés ;
- une carte correctement proposée est nécessairement visible et peut être découverte ;
- un secret non identifié reste entièrement caché ;
- en cas de victoire causée par la troisième mauvaise proposition adverse, aucune carte secrète n’est révélée ou débloquée ;
- le perdant ne débloque aucune carte ;
- une carte déjà découverte ne change pas la progression.

Cette politique respecte le principe « la connaissance se collectionne par la découverte » : un résultat de match seul ne suffit pas, l’identification correcte est nécessaire.

Après résolution, une fiche complète n’est ouvrable que par rapport à la progression locale commune de l’appareil. Le MVP sans compte ne distingue pas les bibliothèques personnelles des deux personnes. Il conserve une bibliothèque d’appareil. Cette limite doit être expliquée dans l’aide du mode, sans introduire de profils déguisés.

## Revanche

Une revanche :

- conserve la collection et les noms temporaires ;
- recompose un plateau selon les règles normales ;
- exige deux nouveaux choix secrets ;
- fait commencer l’autre joueur ;
- ne conserve aucun état d’élimination ;
- n’entretient pas de score de série persistant.

Un simple récapitulatif de la session en cours pourrait être envisagé plus tard, mais il est hors MVP.

## Interruption et abandon

Une fermeture, un arrêt de l’application ou une interruption système durable met fin à la partie locale. Aucune reprise n’est proposée dans le MVP.

Le passage bref en arrière-plan masque immédiatement l’écran. Si l’application revient tant que la session en mémoire est encore valide, elle peut exiger un écran neutre ; aucune garantie de reprise n’est toutefois fournie. Un abandon ne débloque aucune carte.

## Cas limites

### Même secret choisi

Le Joueur 2 choisit à nouveau sans que le premier secret soit révélé. Le choix du Joueur 1 n’est pas modifié.

### Une seule candidate restante

Le joueur actif doit quand même la proposer. S’il pose une autre question valide, la règle d’alternance continue.

### Mauvaise proposition au premier tour

La première tentative est consommée, la carte proposée est éliminée et le tour passe à l’adversaire.

### Fermeture pendant une réponse ou un choix secret

La partie est abandonnée sans résultat, révélation ni découverte.

### Pack mis à jour

Une mise à jour ne s’active pas au milieu de la session en mémoire. Si la partie est interrompue, elle est abandonnée sans progression.

## Accessibilité et usage physique

- les consignes de passage de main sont courtes, lisibles et accompagnées d’un indicateur non coloré ;
- le bouton « Je suis prêt » ne doit pas révéler le contenu avant une action volontaire ;
- un délai ou une animation ne remplace jamais cette confirmation ;
- le rappel du secret est accessible mais protégé contre un toucher accidentel ;
- les réponses peuvent être lues par synthèse vocale seulement après la confirmation du joueur actif ;
- les sons de réponse sont désactivables afin de ne pas révéler « Oui » ou « Non » à distance si les joueurs choisissent une partie discrète.

## Critères d’acceptation

- Deux joueurs terminent une partie avec un seul appareil et sans réseau.
- Chaque joueur choisit une carte sans voir celle de l’autre.
- Les deux joueurs ont des plateaux de déduction indépendants.
- Une question est posée oralement, puis reçoit la confirmation déterministe correspondant au secret adverse.
- Le joueur élimine manuellement les cartes après la réponse.
- Le changement de joueur ne montre aucune donnée privée du tour précédent.
- La mise en arrière-plan masque la partie.
- Une proposition correcte donne la victoire à son auteur.
- Une proposition incorrecte consomme une tentative et termine le tour ; la troisième donne la victoire à l’adversaire.
- Seule une identification correcte peut créer une nouvelle découverte.
- Une interruption met fin à la partie sans révélation ni progression.
- Une revanche change le premier joueur et exige de nouveaux secrets.

## Hors périmètre

- jeu sur deux appareils ;
- réponse non vérifiée par l’application ;
- équipes ;
- plus de deux joueurs ;
- chronomètre, handicap, score persistant ;
- profils locaux individuels ;
- spectateurs ;
- mode en ligne.

## Dépendances documentaires

- [GAMEPLAY.md](GAMEPLAY.md)
- [DISCOVERY_SYSTEM.md](DISCOVERY_SYSTEM.md)
- [COLLECTION_SYSTEM.md](COLLECTION_SYSTEM.md)
- [UI_UX.md](UI_UX.md)
- Décision détaillée : [DECISIONS/0007-local-multiplayer-on-shared-device.md](DECISIONS/0007-local-multiplayer-on-shared-device.md)
