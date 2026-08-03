# Modèle conceptuel d’une carte

## Objectif

Une carte représente un élément d’une collection. Elle possède deux projections strictement indépendantes :

- la projection gameplay sert à la déduction ;
- la projection découverte sert à la consultation après déblocage.

Elles partagent une identité de carte, mais aucune donnée documentaire ne doit influencer une réponse de jeu.

## Invariants

1. Une carte appartient à une collection et à une autorité de pack déterminées.
2. Son identifiant persistant ne dépend ni de son nom, ni de sa langue, ni de son image.
3. La projection gameplay est complète pour les questions auxquelles la carte participe.
4. La projection découverte peut être riche ou minimale, mais possède un socle éditorial valide.
5. Les médias sont référencés par identité et rôle, pas inférés depuis un chemin.
6. Un changement de texte ou de média ne crée pas une nouvelle carte.
7. Une carte retirée n’autorise pas le recyclage de son identifiant.
8. L’état « découvert » appartient à la progression locale, jamais au pack.

## Identité

L’identité conceptuelle complète comprend :

| Élément | Rôle |
|---|---|
| Autorité de pack | Évite les collisions entre auteurs ou catalogues. |
| Identifiant de pack | Lie la carte à son unité installable. |
| Identifiant de collection | Distingue les collections d’un même pack. |
| Identifiant de carte | Identité stable dans la collection. |
| Version de contenu | Donne le contexte éditorial d’une lecture ou d’une partie, sans changer l’identité. |

Le nom affiché est un attribut éditorial mutable. Deux cartes peuvent avoir le même nom si le pack garantit leur distinction visuelle et ludique, mais l’auteur doit recevoir un avertissement de clarté.

## Enveloppe éditoriale

Une carte possède des métadonnées communes :

- état actif, archivé ou retiré ;
- ordre éditorial facultatif ;
- langue de repli ;
- crédits généraux ;
- date éditoriale de dernière révision ;
- alias d’ancienne identité uniquement pour migration ;
- étiquettes éditoriales qui n’entrent pas automatiquement dans le gameplay.

Une étiquette éditoriale n’est pas un attribut de gameplay. Si l’auteur veut l’utiliser dans une question, il doit la déclarer explicitement dans la projection gameplay.

## Projection gameplay

### Finalité

La projection gameplay répond à une seule question : quelles réponses cette carte produit-elle pour les questions structurées du pack ?

### Contenu

- référence vers le visuel principal de plateau ;
- nom localisé toujours visible sur le plateau ;
- ensemble de valeurs d’attributs indexées par identifiants ;
- éligibilité à la partie ;
- éventuels groupes de coexistence déclaratifs lorsque certaines cartes ne doivent pas partager un plateau ;
- texte alternatif bref nécessaire à l’accessibilité du visuel de jeu.

Elle ne contient pas :

- description longue ;
- anecdote ;
- source documentaire ;
- galerie ;
- lien externe ;
- son de découverte ;
- progression ou statut de déblocage.

### Valeurs d’attributs

Chaque valeur correspond à une définition du dictionnaire de collection. Les familles autorisées sont décrites dans [GAMEPLAY.md](GAMEPLAY.md).

Règles de qualité :

- les booléens sont explicitement vrais ou faux ;
- une absence n’est jamais assimilée à faux ;
- les choix utilisent des identifiants de valeur, non des textes localisés ;
- un choix multiple ne contient pas de doublon ;
- les nombres utilisent l’unité et les bornes définies par l’attribut ;
- une catégorie ordonnée utilise une valeur de l’ordre déclaré ;
- toute valeur hors vocabulaire bloque la validation.

### Visuel de plateau

Le visuel de gameplay privilégie la comparaison : cadrage cohérent, sujet lisible, fond et contraste suffisants. Il peut différer de l’image héro de la fiche.

Le pack fournit :

- le média source ou ses variantes ;
- un texte alternatif ;
- un point focal de recadrage si nécessaire ;
- les crédits et la licence ;
- un substitut compatible avec les contextes de faible résolution.

Le moteur ne modifie pas sémantiquement l’image pour produire un indice absent.

## Projection découverte

### Finalité

La projection découverte donne envie d’en savoir davantage après la victoire. Elle est consultable seulement selon les règles de déblocage.

### Socle obligatoire

- nom localisé ;
- description courte localisée ;
- image principale ou visuel réutilisable autorisé ;
- crédits et licence ;
- au moins une caractéristique ou un paragraphe apportant une information au-delà du nom ;
- langue de repli complète.

### Contenu facultatif

- sous-titre ou nom scientifique ;
- description longue structurée en sections ;
- galerie d’images ;
- extraits sonores ;
- caractéristiques sous forme de couples libellé/valeur ;
- anecdotes ;
- chronologie ;
- informations géographiques ;
- sources et liens externes ;
- crédits détaillés ;
- contenu d’accessibilité supplémentaire.

Le modèle ne crée pas de champ thématique dans le moteur tel que « habitat », « puissance » ou « première apparition ». Ces notions sont exprimées comme caractéristiques éditoriales localisées fournies par le pack.

### Description structurée

Pour éviter une fiche monolithique, la découverte accepte des blocs éditoriaux génériques, ordonnés et localisés. Les types du MVP restent limités : texte, caractéristiques, image, galerie, anecdote, audio et liens.

Ces blocs sont rendus par des composants maîtrisés par l’application. Le pack ne fournit ni mise en page arbitraire, ni script, ni style exécutable. Une capacité non comprise est refusée ou ignorée selon son caractère obligatoire déclaré par le contrat.

### Caractéristiques documentaires

Une caractéristique possède un libellé et une valeur destinés à la lecture. Elle peut répéter une information proche d’un attribut de gameplay, mais aucune liaison automatique n’existe.

Exemple conceptuel : l’attribut de gameplay peut être une catégorie stable « grande taille », tandis que la fiche indique une mesure précise avec une source. Modifier la mesure documentaire ne doit pas changer la partie sans décision éditoriale explicite sur l’attribut.

### Anecdotes

Une anecdote est courte, autonome et facultative. Elle ne doit pas prendre la forme d’une question de quiz. Son ordre peut être éditorial ou varier pour la consultation, sans impact sur le déblocage.

### Liens et sources

Chaque lien comprend : libellé, destination, type de source, langue éventuelle et avertissement de sortie de l’application. Le pack ne peut pas déclencher une ouverture sans action du joueur.

Les sources servent à la confiance éditoriale, pas à transformer la fiche en bibliographie obligatoire.

## Séparation des projections

La séparation est appliquée à quatre niveaux :

### Modèle

Les champs sont placés dans deux ensembles distincts reliés par l’identité de carte.

### Services

Le moteur de déduction reçoit seulement la projection gameplay. Il n’a pas accès à la projection découverte.

### Interface

Le plateau utilise une vue de jeu minimale. La fiche est un écran séparé soumis à une autorisation de progression.

### Tests

Un test d’architecture doit démontrer qu’une modification de description, galerie, anecdote ou lien ne change aucune réponse calculée.

## Éligibilité

Une carte peut être :

- active et jouable ;
- active mais consultable seulement, si sa projection découverte est valide mais son gameplay incomplet ;
- archivée, si elle reste dans une bibliothèque historique mais ne rejoint plus les nouveaux plateaux ;
- retirée, si ses ressources ne sont plus distribuées.

Une carte consultable seulement ne compte pas dans le total jouable d’une nouvelle partie. Sa présence dans le total de collection doit suivre une règle éditoriale explicite ; pour le MVP, le total affiché correspond aux cartes actives découvrables.

## Localisation d’une carte

- l’identité et les valeurs de gameplay restent indépendantes de la langue ;
- le nom, les descriptions et libellés sont localisés ;
- la langue de repli est obligatoire ;
- un média peut disposer d’un texte alternatif différent par langue ;
- une image contenant du texte doit déclarer sa dépendance linguistique ;
- une traduction incomplète utilise le repli sans créer une autre carte.

## Évolution d’une carte

### Correction éditoriale

Nom, texte, source ou média peuvent être corrigés sans perdre la découverte.

### Changement de gameplay

Modifier une valeur d’attribut peut changer les réponses. Le pack doit augmenter sa version et ne jamais appliquer la modification à une partie active. La validation recherche les nouveaux conflits ou impossibilités.

### Scission

Si une carte devient deux concepts distincts, l’ancienne identité peut être archivée. La progression ne peut pas être attribuée silencieusement aux deux nouvelles cartes. Une règle de migration choisit au plus une continuité ou conserve seulement l’historique archivé.

### Fusion

Si deux cartes deviennent une seule, une table de migration explicite peut attribuer la découverte à la nouvelle identité lorsqu’au moins une ancienne carte était connue. Cette politique doit être annoncée dans les notes éditoriales.

### Retrait légal ou éditorial

Le média peut devenir indisponible. Le système conserve l’identité et la découverte historique, mais n’affiche pas une ressource sans droit. La carte est retirée des nouveaux plateaux.

## Contrôle d’accès à la fiche

Le pack ne décide pas si une carte est découverte. L’application demande au système de progression si la fiche est déverrouillée.

Avant découverte, l’interface peut montrer uniquement :

- silhouette ou emplacement verrouillé ;
- numéro ou position si la collection l’utilise ;
- aucun texte ou média révélant involontairement l’identité.

La liste des collections peut présenter des cartes vues sur un plateau sans les considérer comme découvertes. Voir n’est pas débloquer ; identifier correctement l’est.

## Validation d’une carte

### Bloquants gameplay

- identité absente ou dupliquée ;
- visuel de plateau requis absent ;
- valeur manquante pour une question active ;
- valeur hors domaine ;
- impossibilité de distinguer la carte de certaines candidates ;
- référence à un attribut inexistant.

### Bloquants découverte

- nom ou description minimale absent dans la langue de repli ;
- média obligatoire introuvable ;
- crédit ou licence requis absent ;
- bloc non supporté déclaré obligatoire ;
- lien ou média ne respectant pas la politique de sécurité.

### Avertissements

- nom identique à une autre carte ;
- image difficile à comparer ;
- peu de contenu documentaire ;
- anecdote excessivement longue ;
- question très déséquilibrée ;
- texte alternatif insuffisant.

## Critères d’acceptation

- Une fiche peut être enrichie sans modifier le résultat d’une seule question.
- Une traduction peut changer tous les textes sans changer l’identité ou la progression.
- Le moteur de déduction peut fonctionner sans charger la description documentaire.
- Une valeur gameplay absente n’est jamais interprétée comme une réponse négative.
- Une carte retirée ne cède jamais son identité à une nouvelle carte.
- Une carte non découverte ne donne pas accès à ses blocs documentaires.
- Les crédits et licences accompagnent chaque média nécessitant une attribution.
- Les caractéristiques thématiques restent déclaratives et ne créent pas de champ spécial dans le moteur.

## Documents associés

- [GAMEPLAY.md](GAMEPLAY.md)
- [PACK_SYSTEM.md](PACK_SYSTEM.md)
- [DISCOVERY_SYSTEM.md](DISCOVERY_SYSTEM.md)
- [COLLECTION_SYSTEM.md](COLLECTION_SYSTEM.md)
