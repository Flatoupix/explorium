# Spécification UI et UX

## Objectif

L’interface d’Explorium doit donner immédiatement envie de jouer, rendre la déduction lisible sur un téléphone et transformer la victoire en curiosité sans adopter les codes d’une encyclopédie ou d’une application scolaire.

Ce document spécifie l’expérience du MVP. La direction artistique détaillée, les maquettes haute fidélité et les tests sur appareils seront réalisés après validation de la documentation.

## Principes d’expérience

### Jouer avant de consulter

Les actions de jeu sont prioritaires sur les contenus documentaires dans la hiérarchie. L’accueil invite à continuer ou choisir une collection ; il ne commence pas par une barre de recherche encyclopédique.

### Une décision principale par écran

Chaque écran met en avant l’action attendue : choisir une collection, poser une question, confirmer une carte, passer le téléphone ou ouvrir une fiche. Les actions secondaires existent sans concurrencer visuellement la principale.

### Montrer le raisonnement

Le plateau garde visibles les cartes éliminées et le nombre restant. L’historique associe chaque question à sa réponse. Le joueur doit pouvoir expliquer pourquoi une carte est encore candidate.

### Séparer les temps

La partie, la célébration et la fiche ont des rythmes distincts :

- partie : dense, comparative, orientée décision ;
- victoire : courte, expressive, centrée sur la trouvaille ;
- fiche : calme, éditoriale, librement consultable.

### Être chaleureux sans infantiliser

Le ton encourage. Il ne note pas, ne donne pas de leçon et ne transforme pas une mauvaise proposition en jugement sur les connaissances.

## Plateformes et orientations

Le MVP cible les téléphones et tablettes Android en orientation portrait. La mise en page est adaptative entre ces deux catégories. Le paysage et iOS sont hors de la première cible de livraison, même si Flutter doit préserver un portage iOS ultérieur.

Le produit reste tactile et utilisable d’une main pour le solo. Le multijoueur suppose des passages de main et privilégie des actions centrales, larges et non ambiguës.

## Architecture de navigation

### Niveau racine

Le MVP comporte trois destinations principales :

- Accueil ;
- Collections ;
- Ma collection.

Selon les tests, Accueil et Collections peuvent partager une même destination visuelle, mais leurs responsabilités restent distinctes : l’accueil relance une expérience, la liste donne accès à tout le contenu installé.

Les réglages et crédits sont accessibles depuis une action secondaire. Ils ne constituent pas une destination de jeu principale.

### Navigation de partie

Une partie s’ouvre au-dessus de la navigation principale et possède son propre flux contrôlé. Revenir en arrière ne doit pas abandonner silencieusement : le solo est suspendu ; le local demande une confirmation et masque les secrets.

### Liens profonds internes

L’application peut naviguer vers une collection ou une fiche découverte par identifiant. Un lien vers une carte inconnue s’arrête sur la collection et ne contourne pas le déblocage.

## Écran Accueil

### Rôle

Donner une prochaine action évidente en moins de quelques secondes.

### Contenu prioritaire

1. identité Explorium et salutation neutre, sans profil ;
2. reprise d’une partie suspendue, si elle existe ;
3. dernière collection jouée avec action « Continuer à explorer » ;
4. accès aux collections ;
5. aperçu de progression récent ou nouvelle découverte ;
6. accès au mode Deux Joueurs Local.

### États

#### Premier lancement

Une proposition simple présente la promesse : choisir une collection, poser des questions, découvrir une carte. L’action mène au choix de collection. Un long carrousel d’onboarding est exclu.

#### Partie suspendue

La reprise est l’action principale. Le joueur peut ouvrir un menu secondaire pour abandonner.

#### Aucune collection jouable

L’écran explique si les packs sont absents, invalides ou incompatibles et propose l’action appropriée. Il ne montre pas un écran vide.

#### Progression existante

La dernière collection et son compteur sont présentés sans séries, score quotidien ou urgence artificielle.

## Écran Liste des collections

### Carte de collection

- couverture ;
- titre ;
- accroche courte ;
- compteur numérique découvert/total ;
- progression visuelle accessible ;
- statut de disponibilité ;
- action implicite d’ouverture.

Les collections scientifiques et de culture populaire utilisent exactement le même composant et la même hiérarchie.

### Organisation

L’ordre privilégie la continuité d’usage, puis l’ordre éditorial. Une liste ou grille adaptative est choisie selon la largeur. La progression ne doit pas masquer la couverture.

### États spéciaux

- mise à jour enrichissant la collection ;
- pack incompatible ;
- collection installée mais non jouable ;
- progression locale existante, pack désinstallé ;
- collection complète.

Chaque état dispose d’un libellé lisible et d’une action, si elle existe.

## Écran Détail d’une collection

### Zone supérieure

- couverture, titre et courte description ;
- progression ;
- action « Jouer en solo » ;
- action « Deux joueurs » ;
- informations de langue, auteur et crédits dans un niveau secondaire.

### Aperçu de cartes

La grille suit les règles de [COLLECTION_SYSTEM.md](COLLECTION_SYSTEM.md). Les cartes découvertes sont identifiables ; les cartes inconnues restent mystérieuses sans employer un faux contenu.

### Priorité

Jouer reste plus visible que lire le détail du pack. La collection personnelle est présente, mais l’écran ne devient pas un catalogue documentaire.

## Écran Ma collection

### Rôle

Offrir un accès transversal aux découvertes, organisé d’abord par collection.

### Contenu

- collections ayant au moins une découverte ;
- progression de chacune ;
- dernières découvertes locales ;
- accès aux grilles complètes ;
- état vide invitant à une première partie.

Le MVP n’ajoute ni recherche globale, ni favoris, ni taxonomie croisée entre packs. Ces outils risqueraient de faire basculer l’expérience vers l’encyclopédie avant que la boucle de jeu soit validée.

## Écran de partie Solo

### Barre supérieure

- retour/suspension ;
- titre court de collection ;
- nombre de candidates restantes ;
- accès à l’historique.

La carte secrète et toute information permettant de l’inférer sont absentes.

### Plateau

- grille adaptative de cartes ;
- image et nom toujours visibles sur chaque carte ;
- distinction nette entre active, sélectionnée et éliminée ;
- conservation de l’emplacement après élimination ;
- possibilité d’agrandir une carte sans ouvrir sa fiche ;
- défilement si la taille de plateau dépasse l’espace disponible ;
- indication permanente du nombre restant.

L’élimination ne réorganise pas la grille. Un réarrangement nuirait à la mémoire spatiale et à la perception de progression.

### Zone d’action

L’action principale est « Poser une question » tant qu’aucune carte n’est sélectionnée. Lorsqu’une carte active est sélectionnée, « Proposer cette carte » devient disponible et une action claire permet de désélectionner.

### Première utilisation

Des aides contextuelles pointent successivement le plateau, les questions et la proposition. Elles sont ignorables et ne bloquent pas la recherche autonome.

## Sélecteur de questions

### Présentation

Le sélecteur s’ouvre dans une surface laissant comprendre qu’on reviendra au plateau. Il contient :

- titre « Quelle question veux-tu poser ? » ;
- catégories éditoriales si fournies ;
- questions lisibles sous forme de lignes tactiles ;
- marque des questions déjà posées ;
- fermeture explicite.

### Règles de clarté

- pas de score d’efficacité ;
- pas de recommandation « meilleure question » ;
- pas d’attribut brut ou d’opérateur technique ;
- une question indisponible est masquée plutôt que grisée sans explication ;
- si la liste est longue, une recherche locale porte sur les libellés, pas sur du texte libre envoyé au moteur.

### Confirmation

Un toucher sélectionne une question et une confirmation courte peut être requise si le geste est difficile à annuler. Le choix final et la réponse sont annoncés dans l’ordre aux technologies d’assistance.

## Réponse et élimination

Le retour au plateau montre :

- la question ;
- la réponse « Oui » ou « Non » ;
- les cartes nouvellement éliminées ;
- le nouveau total.

L’animation doit durer assez longtemps pour être comprise mais ne pas ralentir les sessions répétées. Après quelques parties, elle peut être raccourcie selon un réglage général, jamais supprimée au point de masquer le lien causal.

Avec réduction des mouvements, une transition par contraste, icône et texte remplace les mouvements de cartes.

## Proposition finale

La sélection ouvre une vue suffisamment grande pour vérifier le visuel et le nom. Le bouton de confirmation indique clairement qu’une erreur consommera l’une des trois tentatives.

Actions :

- principale : confirmer ;
- secondaire : continuer à observer.

La couleur seule ne distingue jamais ces actions. Une double confirmation supplémentaire n’est pas nécessaire.

## Écran de victoire

### Carte nouvelle

Le résultat conduit à l’expérience « Nouvelle découverte » définie dans [DISCOVERY_SYSTEM.md](DISCOVERY_SYSTEM.md). La célébration montre la trouvaille et la progression, puis propose la fiche.

### Carte connue

Le titre félicite la déduction, indique « Carte retrouvée » et propose fiche, revanche ou retour. La progression ne s’anime pas comme si elle avait changé.

### Hiérarchie

1. résultat ;
2. carte ;
3. statut de découverte ;
4. fiche ou revanche ;
5. retour.

## Écran de défaite

Le ton est factuel et encourageant. Après la troisième mauvaise proposition, l’écran rappelle que les tentatives sont épuisées sans montrer le nom, l’image ou la fiche de la carte secrète.

- action principale : rejouer ;
- action secondaire : revenir à la collection ;
- aucun raccourci vers une fiche susceptible de révéler le secret ;
- aucun accès contournant la découverte.

## Fiche documentaire

### En-tête

- image principale ;
- nom ;
- sous-titre facultatif ;
- statut et date de découverte facultative ;
- retour vers la position précédente.

### Corps

Les blocs fournis par le pack suivent un ordre éditorial. L’application maîtrise leur rendu afin de préserver accessibilité, sécurité et cohérence.

- description courte visible sans effort ;
- sections longues repliables seulement si cela améliore la lisibilité ;
- caractéristiques en couples clairs ;
- anecdotes visuellement légères ;
- galerie ouverte sur action ;
- audio jamais automatique ;
- sources et crédits disponibles sans dominer la fiche ;
- liens externes annoncés.

### Sortie

Le joueur peut revenir, naviguer parmi les cartes découvertes voisines ou relancer une partie. La fiche ne se termine pas par un quiz.

## Deux Joueurs Local

### Configuration

Le parcours explique en une phrase que le téléphone sera passé. Les champs de noms sont facultatifs. La collection et les règles doivent être visibles par les deux joueurs avant les secrets.

### Écran de confidentialité

Il utilise :

- fond neutre sans carte ;
- nom du joueur attendu ;
- consigne « Passe le téléphone » ;
- bouton « Je suis prêt » ;
- aucune information issue du tour précédent.

L’écran ne disparaît jamais sur minuterie.

### Choix secret

La grille ressemble au plateau pour éviter un nouvel apprentissage. La confirmation masque immédiatement la sélection. Un rappel du secret est disponible pendant le tour via une action protégée.

### Tour

La barre supérieure indique le joueur actif, ses tentatives restantes et que le but est de trouver la carte adverse. Le plateau et l’historique sont propres à ce joueur.

Après sélection d’une question, l’interface invite le joueur à la poser oralement. L’adversaire répond, puis l’action « Vérifier la réponse » affiche la réponse officielle. Le joueur actif élimine ensuite manuellement les cartes et confirme la fin de son tour.

Une mauvaise proposition consomme une tentative, élimine la carte proposée et déclenche le passage de main. La troisième erreur termine la partie.

### Résolution

Une fois la partie terminée, l’écran devient commun. Seule une carte correctement identifiée est révélée ; tout secret non identifié reste caché. Le statut de découverte suit les règles du mode local.

Une fermeture ou interruption durable abandonne la partie locale. Aucune reprise n’est proposée au MVP.

## États de chargement, vide et erreur

### Chargement

Les chargements locaux doivent être brefs. Une structure de l’écran peut apparaître sans inventer de carte ou progression. Une animation thématique ne doit pas masquer une validation longue.

### Vide

Chaque vide explique :

- ce qui manque ;
- pourquoi cela importe ;
- quelle action est possible.

Exemples : aucune découverte, aucune collection jouable, aucun historique de question.

### Erreur

Le message évite les codes techniques dans le parcours joueur. Un détail copiable peut exister dans une zone de diagnostic. L’action sûre est proposée : réessayer, revenir, abandonner la partie incompatible ou restaurer la version du pack.

Une erreur ne doit jamais débloquer une carte, résoudre une partie ou effacer automatiquement une progression.

## Accessibilité

### Vision

- contraste conforme aux recommandations des plateformes ;
- états complétés par icônes, motifs ou texte ;
- zoom d’image et taille de texte dynamique ;
- point focal de média pour limiter les recadrages destructeurs ;
- support des thèmes clair et sombre si validé par la direction artistique, sans retarder le socle accessible.

### Motricité

- zones tactiles suffisamment grandes ;
- aucune action de jeu fondée sur un geste complexe seulement ;
- alternative aux glissements ;
- confirmation pour proposition et suppression ;
- défilement qui n’entre pas en conflit avec la sélection.

### Cognition

- vocabulaire stable ;
- phrases courtes en partie ;
- historique visible ;
- nombre d’actions simultanées limité ;
- animation explicative non nécessaire à la compréhension finale.

### Audition

- aucun son indispensable ;
- commandes d’audio avec état visible ;
- transcription ou description pour les sons documentaires lorsque le pack en fournit ;
- réponses toujours affichées en texte.

### Technologies d’assistance

- ordre de lecture cohérent ;
- libellés distincts pour cartes actives, éliminées et verrouillées ;
- annonce du nombre restant après élimination ;
- secret jamais annoncé sur l’écran de passage ;
- changement de contexte annoncé à la résolution.

## Mouvement, son et retour haptique

Les animations servent la causalité : montrer une élimination, révéler une découverte, protéger un passage de main. Elles ne servent pas à allonger artificiellement une session.

Les sons et retours haptiques sont courts, désactivables et respectent les réglages système. Aucun média documentaire ne se lance automatiquement.

## Identité et thèmes

Le socle visuel est « Expédition contemporaine » : bleu nuit et ivoire, accents ambre, corail et turquoise, formes inspirées des cartes, portails, boussoles et coordonnées.

Le MVP fournit un thème clair et un thème sombre. Le réglage Android est suivi par défaut et un choix manuel reste disponible.

Chaque pack peut personnaliser couleurs d’accent, textures, cadres, dos de cartes, illustrations, animations et sons d’ambiance. Navigation, composants, actions, accessibilité et typographie fonctionnelle restent stables. Un thème de pack invalide utilise le thème Explorium de repli.

## Localisation et rédaction

Le MVP est disponible en français et en anglais. L’interface et les deux packs pilotes sont complets dans les deux langues.

- aucun texte essentiel n’est incrusté dans une image générique ;
- les conteneurs acceptent l’expansion des traductions ;
- les nombres suivent les conventions locales ;
- la formulation des questions vient intégralement du pack ;
- le moteur ne construit pas une phrase par concaténation ;
- les noms propres et crédits respectent les données éditoriales.

### Lexique français recommandé

| Employer | Éviter dans le parcours principal |
|---|---|
| Découverte | Récompense, loot |
| Collection | Inventaire |
| Question | Test |
| Proposition | Réponse au quiz |
| Observer | Étudier |
| Rejouer | Réviser |
| Carte inconnue | Niveau verrouillé |

## Confidentialité et confiance

Le MVP ne demande pas de compte ni de donnée personnelle. Il explique que la progression est locale. Les liens externes, licences et crédits sont transparents. Le mode local masque les secrets lors des aperçus système et changements de joueur.

Les réglages permettent :

- sons et vibrations ;
- réduction du mouvement selon le support système ;
- réinitialisation ciblée de progression ;
- consultation des licences et crédits ;
- informations sur le stockage local.

## Tests UX prioritaires

### Compréhension initiale

- le joueur trouve comment commencer ;
- il distingue question et proposition ;
- il comprend pourquoi des cartes sont éliminées.

### Boucle de découverte

- il comprend qu’une carte a été ajoutée ;
- il sait que la fiche est facultative ;
- il retrouve plus tard la carte dans sa collection.

### Local partagé

- aucun secret n’est révélé pendant la passation ;
- les joueurs comprennent à qui donner l’appareil ;
- ils distinguent leur carte secrète de leur plateau de recherche.

### Accessibilité

- navigation complète avec lecteur d’écran ;
- texte agrandi ;
- réduction des mouvements ;
- usage sans son ;
- états reconnaissables sans couleur.

## Critères d’acceptation

- L’action principale de chaque écran est identifiable sans explication externe.
- La première partie peut être terminée avec une aide contextuelle courte.
- L’élimination conserve la disposition du plateau et explique son résultat.
- Une fiche inconnue ne peut pas être ouverte par navigation interne.
- La fiche peut être quittée immédiatement sans conséquence.
- Les collections de thèmes différents utilisent les mêmes parcours.
- Le mode local masque tout contenu privé à chaque passage et arrière-plan.
- Toutes les actions essentielles fonctionnent sans son, couleur seule ou geste complexe.
- Les erreurs de pack ou de persistance ne sont jamais présentées comme une défaite.

## Hors périmètre UI du MVP

- éditeur de pack ;
- catalogue communautaire ;
- compte, avatar ou profil ;
- classements, défis et badges ;
- boutique et achats ;
- chat ou notifications ;
- recherche encyclopédique globale ;
- personnalisation avancée du plateau ;
- partage social de résultats.
