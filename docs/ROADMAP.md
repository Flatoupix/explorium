# Roadmap d’Explorium

## Statut et règle de départ

Cette roadmap décrit une séquence de livraison, pas un engagement de dates. Les estimations calendaires dépendront de la taille de l’équipe, des appareils cibles, du volume du premier pack et du niveau de finition artistique validé.

La Phase 0 — cadrage documentaire — a été validée le 2026-08-03. Le développement peut commencer par la tranche verticale définie dans [MVP_SCOPE.md](MVP_SCOPE.md).

## Principes de planification

1. Valider un risque structurel avant de multiplier les fonctionnalités.
2. Construire une tranche verticale jouable tôt après la validation.
3. Tester le caractère universel avec au moins deux thèmes réellement différents.
4. Ne pas bâtir d’infrastructure communautaire dans le MVP.
5. Traiter accessibilité, reprise et migration comme des exigences, pas des finitions.
6. Garder une porte de sortie à chaque jalon : un incrément doit être démontrable et vérifiable.
7. N’ajouter aucune fonctionnalité non spécifiée sans mise à jour documentaire validée.

## Vue d’ensemble

| Phase | Résultat attendu | Porte de sortie |
|---|---|---|
| 0. Vision et spécifications | Documentation cohérente et validée | franchie le 2026-08-03 |
| 1. Réduction des risques | Choix techniques et contrats prouvés | prototypes et tests de faisabilité concluants |
| 2. Fondation data-driven | Packs validés, installés et projetés | deux packs passent le même validateur |
| 3. Boucle Solo | Partie complète sans progression | déduction jouable et reprenable |
| 4. Découverte et collection | Victoire persistante, fiches et bibliothèque | boucle fondatrice complète |
| 5. Deux Joueurs Local | Partie partagée sans fuite de secret | tests de passation, élimination manuelle et abandon conclus |
| 6. Expérience MVP complète | Accueil, navigation, états et réglages | tous les parcours du PRD présents |
| 7. Qualité et contenu pilote | Stabilité, accessibilité, performance | critères bêta atteints |
| 8. Bêta et lancement MVP | Produit distribué et observé avec consentement | validation du lancement |
| 9. Après MVP | Priorités apprises, pas présupposées | nouvelle spécification validée |

## Phase 0 — Vision et spécifications

### Objectif

Transformer le PRD fondateur en contrat partagé entre produit, contenu, design et ingénierie.

### Livrables

- vision et garde-fous ;
- gameplay universel ;
- solo et multijoueur local ;
- contrat de packs ;
- modèle de carte ;
- découverte et collection ;
- UX de chaque écran ;
- architecture et décisions techniques ;
- roadmap ;
- registre de décisions.

### Décisions validées

- Questions structurées, sans texte libre.
- Plateau de 24 cartes, minimum de 12.
- Trois tentatives avant défaite.
- Élimination automatique en Solo et manuelle en local.
- Bibliothèque unique par installation.
- Flutter/Dart, Android téléphone/tablette portrait.
- Packs pilotes Dinosaures et Consoles rétro, 32 cartes chacun.
- Packs officiels certifiés uniquement.

### Porte de sortie

Porte franchie le 2026-08-03.

## Phase 1 — Réduction des risques

### Objectif

Après validation documentaire, éprouver les hypothèses susceptibles de remettre en cause un choix technique sans construire prématurément l’application entière.

### Travaux

- prototype de grille adaptative avec 24 cartes ;
- animation d’élimination normale et avec réduction des mouvements ;
- test de lecteur d’écran et texte agrandi ;
- prototype de passage de main et masquage de l’aperçu système ;
- essai d’installation atomique d’un pack de taille représentative ;
- mesure de décodage et mémoire des médias ;
- essai de transaction interruption/victoire/découverte ;
- vérification des bibliothèques de stockage et de cycle de vie ;
- mise en place d’un téléphone et d’une tablette Android de référence.

### Livrables

- compte rendu de faisabilité ;
- seuils de performance chiffrés sur appareils de référence ;
- confirmation ou remplacement de la décision Flutter ;
- décisions techniques actualisées ;
- aucun contenu produit codé en dur dans les prototypes destinés à survivre.

### Porte de sortie

Le plateau reste fluide, accessible et lisible ; le stockage restaure un état transactionnel ; le mode partagé peut masquer ses secrets ; aucun blocage majeur de framework.

## Phase 2 — Fondation data-driven

### Objectif

Établir le contrat universel avant de construire la boucle complète.

### Travaux

- schéma formel du manifeste et du contenu ;
- chargeur de format ;
- validateur structurel et ludique ;
- diagnostics bloquants et avertissements ;
- installation atomique ;
- catalogue local ;
- versionnage et conservation d’une version référencée ;
- projections gameplay, découverte et catalogue séparées ;
- localisation et langue de repli ;
- résolution de médias ;
- deux packs pilotes sous le même contrat.

### Packs pilotes validés

- Dinosaures : 32 cartes, illustrations naturalistes organiques, validation scientifique.
- Consoles rétro : 32 cartes, noms réels, pixel art revisité, audit de marques et droits avant publication.
- Interface et packs complets en français et en anglais.

### Porte de sortie

- aucun identifiant thématique dans le moteur ;
- les deux packs passent le validateur ;
- chacun produit une collection navigable ;
- un pack volontairement invalide est isolé ;
- une mise à jour compatible et une incompatible suivent la politique documentée.

## Phase 3 — Boucle Solo

### Objectif

Livrer le cœur de déduction sans encore dépendre des fiches détaillées.

### Travaux

- composition du plateau ;
- sélection du secret et variété locale ;
- catalogue structuré de questions ;
- réponses binaires ;
- élimination automatique ;
- historique ;
- sélection et confirmation de proposition ;
- gestion transactionnelle de trois tentatives ;
- victoire, défaite, abandon ;
- suspension et reprise ;
- tutoriel contextuel minimal ;
- tests déterministes et par propriétés.

### Démonstration attendue

Une personne choisit l’un des deux packs pilotes, joue entièrement hors ligne, ferme l’application après n’importe quelle réponse, reprend exactement la même partie et obtient un résultat correct.

### Porte de sortie

- aucune réponse ambiguë ;
- aucune partie insoluble acceptée ;
- état restauré identique ;
- une seule candidate n’entraîne pas de victoire automatique ;
- première partie comprise lors de tests utilisateurs courts.

## Phase 4 — Découverte et collection

### Objectif

Fermer la boucle fondatrice « jouer → gagner → découvrir → consulter → rejouer ».

### Travaux

- transaction de découverte idempotente ;
- écran nouvelle découverte ;
- traitement des cartes déjà connues ;
- écran de défaite sans déblocage ;
- collection personnelle ;
- compteurs actifs et archives ;
- fiche à blocs génériques ;
- galeries, audio sur action, sources et crédits ;
- contrôle d’accès aux fiches ;
- migration de progression ;
- désinstallation/réinstallation ;
- réinitialisation ciblée.

### Porte de sortie

- interruption après victoire sans perte ou doublon ;
- mise à jour ajoutant ou retirant une carte correctement reflétée ;
- fiche inconnue inaccessible ;
- consultation entièrement facultative ;
- collection comprise en un regard en test utilisateur.

## Phase 5 — Deux Joueurs Local

### Objectif

Ajouter le second mode du MVP en réutilisant strictement le moteur de déduction.

### Travaux

- configuration et noms temporaires ;
- plateau commun ;
- choix secrets privés et distincts ;
- tirage/alternance du premier joueur ;
- deux états de déduction ;
- élimination manuelle après réponse officielle ;
- interaction hybride : question et réponse orales, vérification par l’application ;
- trois tentatives par joueur ;
- passage de main neutre ;
- masquage au retour d’arrière-plan ;
- rappel protégé du secret ;
- résolution sur proposition correcte ou troisième proposition incorrecte ;
- règle de découverte ;
- abandon sur interruption et revanche ;
- tests de non-divulgation.

### Porte de sortie

Deux joueurs nouveaux terminent une partie sans intervention de l’équipe, sans confondre les plateaux et sans voir le secret adverse avant la résolution.

## Phase 6 — Expérience MVP complète

### Objectif

Relier les tranches fonctionnelles avec la navigation et les états exigés par le PRD.

### Travaux

- accueil premier lancement et reprise ;
- liste et détail des collections ;
- « Ma collection » ;
- réglages de son, mouvement, aide et données ;
- états vides, chargement, incompatibilité et stockage plein ;
- crédits, licences et confidentialité ;
- navigation et liens internes ;
- direction artistique cohérente mais compatible avec l’habillage des packs ;
- textes et traductions de l’application.

### Porte de sortie

Tous les écrans du MVP existent, aucun cul-de-sac n’empêche de rejouer, les erreurs sont récupérables et les deux thèmes emploient les mêmes parcours.

## Phase 7 — Qualité et contenu pilote

### Objectif

Atteindre un niveau de confiance suffisant pour une bêta externe.

### Axes

#### Gameplay

- qualité discriminante des questions ;
- plateaux intéressants ;
- variété sans fausse rareté ;
- cohérence des réponses ;
- compréhension de la proposition finale.

#### Contenu

- exactitude éditoriale ;
- licences et crédits ;
- qualité et cohérence des médias ;
- langue de repli ;
- textes alternatifs ;
- absence de contenu non autorisé.

#### Technique

- tests automatisés ;
- reprise sur interruption ;
- migrations ;
- mémoire, stockage, batterie et démarrage ;
- comportement sur versions OS supportées ;
- installation propre et mise à jour.

#### Accessibilité

- lecteur d’écran ;
- texte dynamique ;
- contraste ;
- réduction des mouvements ;
- utilisation sans son ;
- interactions sans geste complexe.

#### Confidentialité

- aucune dépendance réseau cachée ;
- journaux minimisés ;
- secrets du mode local absents des aperçus ;
- suppression de progression explicite.

### Porte de sortie

Aucun défaut bloquant sur parcours critique, aucun pack incohérent, objectifs de performance atteints et audit d’accessibilité traité selon la sévérité définie.

## Phase 8 — Bêta et lancement MVP

### Bêta restreinte

Objectifs : observer la compréhension réelle, la longueur des parties, la qualité des packs et le désir spontané de consulter/rejouer.

Méthodes compatibles avec la vie privée :

- sessions observées et entretiens ;
- questionnaires volontaires ;
- diagnostics explicitement exportés ;
- instrumentation locale temporaire consentie si spécifiée et validée.

### Questions produit

- La déduction est-elle citée comme source principale de plaisir ?
- Les questions sont-elles assez nombreuses sans être accablantes ?
- L’élimination automatique est-elle comprise ?
- La fiche est-elle perçue comme une récompense facultative ?
- La progression donne-t-elle envie de revenir sans frustration ?
- Le mode local est-il fluide physiquement ?

### Préparation du lancement

- conformité des boutiques et systèmes supportés ;
- politique de confidentialité ;
- licences de tous les packs et médias ;
- mécanisme de retour utilisateur ;
- procédure de correction urgente d’un pack ;
- sauvegarde et restauration testées ;
- messages d’incompatibilité et support.

### Porte de sortie

Validation conjointe produit, contenu, design, technique, qualité et droits. Le lancement ne doit pas compenser un contenu insuffisant par des fonctionnalités hors périmètre.

## Phase 9 — Après MVP

L’ordre réel dépendra des apprentissages. Les pistes sont regroupées par capacités, sans promesse de séquence.

### Chaîne de création et distribution

- validateur autonome ;
- outil de création ;
- prévisualisation ;
- signature et catalogue officiel ;
- publication communautaire ;
- modération, notation et commentaires.

### Identité et continuité

- comptes facultatifs ;
- synchronisation ;
- fusion de progression ;
- collections privées ;
- portabilité des données.

### Jeu connecté

- parties entre appareils ;
- autorité et protocole ;
- invitations ;
- reprise réseau ;
- prévention des révélations ;
- éventuellement défis et classements compatibles avec la vision.

Chaque piste exige un nouveau document de spécification et un ADR avant développement.

## Définition de prêt d’une fonctionnalité

Une fonctionnalité peut entrer en développement si :

- son problème et son utilisateur sont décrits ;
- son lien avec la vision est explicite ;
- parcours nominal, erreurs et hors périmètre sont spécifiés ;
- impacts packs, progression, accessibilité et vie privée sont évalués ;
- critères d’acceptation sont testables ;
- décisions techniques structurantes sont consignées ;
- dépendances de contenu et droits sont disponibles.

## Définition de terminé

Une fonctionnalité est terminée si :

- les critères fonctionnels sont atteints ;
- les invariants du domaine sont testés ;
- les interruptions et erreurs ont un comportement défini ;
- l’accessibilité du parcours est vérifiée ;
- aucun contenu thématique n’a fui dans le moteur ;
- la documentation reflète le comportement réel ;
- les diagnostics ne divulguent pas de donnée sensible ;
- elle fonctionne hors ligne lorsqu’elle appartient au MVP ;
- une revue produit confirme qu’elle renforce la vision.

## Gestion du périmètre

Toute demande apparue pendant le développement est classée :

- nécessaire à un critère MVP existant : intégrer dans la phase concernée ;
- correction d’une ambiguïté : mettre à jour et faire valider la documentation ;
- amélioration non nécessaire : placer dans l’après-MVP ;
- contradiction avec la vision : refuser ;
- fondation technique pour un futur hypothétique : ne faire que la frontière minimale indispensable.

## Risques de programme

| Risque | Signal précoce | Réponse |
|---|---|---|
| Premier pack façonne tout le moteur | noms thématiques dans les modules | exiger le second pack pilote avant le gel du contrat |
| Volume éditorial sous-estimé | fiches et attributs incomplets | pipeline contenu parallèle avec validation automatisée |
| Plateaux peu intéressants | questions très déséquilibrées | rapports de discriminabilité et sessions de jeu |
| Flutter ne satisfait pas l’accessibilité ciblée | prototype lecteur d’écran insuffisant | rouvrir D-005 pendant Phase 1 |
| Migrations trop complexes | identifiants modifiés souvent | gouvernance éditoriale et aperçu de migration |
| Mode local physiquement lourd | passages de main trop fréquents ou confus | tests sur appareil dès Phase 1 et simplification UX |
| Glissement vers l’encyclopédie | accueil centré recherche/fiches | appliquer la priorité jouer avant consulter |
| Périmètre communautaire anticipé | backend avant boucle complète | maintenir la porte MVP et documenter seulement les contrats |

## Prochaine action autorisée

La prochaine action est la première tranche verticale : fondation Flutter Android, pack Dinosaures de développement, plateau de 24 cartes, questions structurées, élimination automatique Solo, trois tentatives, résolution sans révélation après défaite, sauvegarde et reprise. Le détail autoritaire figure dans [MVP_SCOPE.md](MVP_SCOPE.md).
