# Système de collection personnelle

## Intention

La collection personnelle rend visible ce que le joueur a découvert en jouant. Elle doit susciter l’envie de continuer sans ressembler à un inventaire marchand, un Pokédex ou une encyclopédie exhaustive.

Le MVP utilise une progression locale partagée par l’installation. Il n’existe ni compte, ni profil individuel, ni synchronisation Explorium.

## Définitions

| Terme | Définition |
|---|---|
| Collection éditoriale | Ensemble de cartes défini par un pack. |
| Collection personnelle | Projection locale des cartes débloquées dans une collection éditoriale. |
| Total actif | Nombre de cartes actives et découvrables dans la version installée. |
| Nombre découvert | Nombre de cartes actives actuellement débloquées. |
| Progression | Rapport lisible « découvert / total actif ». |
| Entrée verrouillée | Emplacement d’une carte active encore inconnue. |
| Entrée archivée | Découverte liée à une carte retirée des nouvelles parties. |

## Principes

1. La progression représente des découvertes, jamais une monnaie.
2. Chaque identité active compte au plus une fois.
3. Le pack fournit le total et l’ordre ; la progression fournit l’état connu ou inconnu.
4. Une mise à jour peut modifier le total sans retirer une découverte valide.
5. Les cartes verrouillées créent une invitation, mais ne divulguent pas la fiche.
6. La consultation est disponible hors ligne pour les ressources installées.
7. Désinstaller un pack ne supprime pas automatiquement la progression.
8. La bibliothèque locale ne prétend pas distinguer plusieurs personnes.

## Liste des collections

Chaque collection affiche :

- visuel de couverture ;
- titre ;
- résumé très court ;
- progression « X / Y » ;
- état disponible, mise à jour, incompatible ou non jouable ;
- action principale « Ouvrir » ;
- indication de langue de repli si nécessaire.

L’ordre du MVP privilégie :

1. dernière collection jouée ou consultée ;
2. collections avec progression en cours ;
3. autres collections selon l’ordre éditorial.

Une collection complétée reste visible et célébrée, sans devenir un classement.

## Vue d’une collection

### En-tête

- titre et couverture ;
- compteur découvert/total ;
- barre de progression accompagnée du texte numérique ;
- action de jeu solo ;
- action de jeu local ;
- accès à une courte présentation du pack et à ses crédits.

### Grille de cartes

Une carte découverte montre son visuel et son nom. Une carte inconnue montre un emplacement verrouillé cohérent avec la direction artistique, sans nom, description, silhouette révélatrice ou métadonnée documentaire.

Le pack peut fournir un ordre éditorial. En son absence, le moteur emploie un ordre stable indépendant de la langue. Les cartes découvertes et inconnues ne sont pas réordonnées automatiquement après chaque partie, afin que le joueur construise une mémoire spatiale de la collection.

### Interactions

- toucher une carte découverte ouvre sa fiche ;
- toucher une carte verrouillée affiche une invitation légère à jouer, pas un message punitif ;
- filtrer entre toutes, découvertes et inconnues est facultatif dans le MVP mais recommandé si le total dépasse la lisibilité d’une grille simple ;
- recherche textuelle avancée, favoris et tri multiple sont hors MVP.

## Calcul de progression

Le numérateur contient les cartes qui sont à la fois :

- actives dans la collection installée ;
- découvrables ;
- présentes dans la progression locale comme découvertes.

Le dénominateur contient toutes les cartes actives et découvrables de cette version.

Les cartes archivées sont présentées séparément et ne gonflent ni le numérateur ni le dénominateur courant. Ainsi, la progression répond à la question : « combien de cartes actuellement disponibles ai-je découvertes ? »

Le pourcentage visuel est dérivé de ces deux nombres. Les nombres restent l’information principale pour éviter les ambiguïtés d’arrondi.

## Complétion

Lorsque le nombre découvert atteint le total actif :

- la collection reçoit un état visuel « Collection complète » ;
- aucune récompense monétaire ou artificielle n’est ajoutée ;
- le joueur peut continuer à jouer et revoir les fiches ;
- une future mise à jour ajoutant des cartes ramène naturellement la collection à un état incomplet sans retirer l’accomplissement historique éventuel.

Le MVP peut mémoriser la date de première complétion comme donnée locale, mais ne l’affiche pas comme score public.

## Ajout de cartes par mise à jour

Exemple conceptuel : une collection passe de 120 à 126 cartes alors que 63 sont découvertes. La progression devient « 63 / 126 ». Aucune connaissance n’est perdue.

L’interface peut montrer une fois « 6 nouvelles cartes à découvrir ». Elle ne doit pas présenter la baisse du pourcentage comme une régression du joueur.

## Retrait et archivage

Si une carte active est retirée :

- le total courant diminue ;
- sa découverte est conservée dans l’historique ;
- elle apparaît dans une section « Archives » si sa fiche reste distribuable ;
- sinon une entrée minimale conserve son identité et son statut sans média indisponible ;
- elle ne participe plus aux plateaux.

Si la suppression corrige une duplication et qu’une migration explicite existe, la progression suit la décision de migration du pack.

## Installation et désinstallation

### Installation initiale

La collection apparaît à zéro découverte, sauf progression locale préexistante issue d’une installation antérieure compatible.

### Désinstallation

- les médias et définitions du pack peuvent être retirés ;
- les identités découvertes et métadonnées minimales de progression restent ;
- la collection peut apparaître dans une zone « Non installée » si le produit expose la réinstallation ;
- supprimer aussi la progression nécessite une confirmation distincte.

### Réinstallation

Après validation du pack, les identités compatibles retrouvent leur statut. Les migrations déclarées sont appliquées de manière idempotente.

## Persistance locale

La collection personnelle conserve :

- identité de pack et collection ;
- identités des cartes découvertes ;
- première date locale de découverte si disponible ;
- version du pack au moment de la découverte ;
- état de migration ;
- complétion historique facultative ;
- dernière date locale d’ouverture pour l’ordre d’interface.

Elle ne duplique pas les descriptions, galeries ou attributs comme source de vérité. Des caches peuvent exister, mais sont reconstructibles.

## Fiche et navigation

Depuis une fiche découverte, le joueur peut :

- revenir exactement à sa position dans la collection ;
- passer à la carte découverte précédente ou suivante selon l’ordre éditorial ;
- lancer une nouvelle partie dans la même collection ;
- consulter crédits et sources ;
- écouter ou agrandir un média sur action.

Le parcours ne doit pas encourager un défilement infini d’éléments inconnus. Une carte verrouillée n’ouvre pas une fiche partielle.

## Collections sans pack jouable

Une collection peut devenir temporairement non jouable parce que :

- le pack est incompatible ;
- des médias requis manquent ;
- le nombre de cartes éligibles est inférieur au minimum ;
- une mise à jour attend une migration.

La progression existante reste visible lorsque les données nécessaires sont disponibles. L’interface distingue clairement « non jouable » de « progression perdue ».

## Réinitialisation

Deux actions distinctes peuvent être proposées dans les réglages :

- réinitialiser une collection ;
- réinitialiser toute la bibliothèque locale.

Chaque action présente le nombre de découvertes concernées et demande une confirmation explicite. Sans compte ou service de synchronisation, la récupération n’est pas garantie. Les parties actives liées sont également abandonnées pour éviter un état contradictoire.

## Vie privée et portabilité

Le MVP ne transmet pas la bibliothèque à Explorium. Les mécanismes de sauvegarde de l’OS peuvent copier les données selon les choix de l’utilisateur.

Un export/import de progression, une synchronisation et la fusion de bibliothèques sont hors MVP. Le modèle d’identité stable les rend possibles plus tard, mais aucune interface ou protocole n’est construit maintenant.

## Cas limites

| Situation | Résultat attendu |
|---|---|
| Total actif égal à zéro | Collection non jouable ; pas de division ni faux 100 %. |
| Découverte référence une carte inconnue de la version | Conserver comme orpheline jusqu’à migration ou réinstallation. |
| Deux identités migrent vers une | Compter la cible une seule fois. |
| Une identité se scinde en deux | Ne pas débloquer les deux automatiquement. |
| Pack change de langue | Conserver l’ordre et la progression ; actualiser les textes. |
| Date locale invalide | Garder le statut, masquer ou dégrader l’affichage de date. |
| Média archivé indisponible | Présenter une notice, pas une image trompeuse. |
| Progression complète puis ajout de cartes | Afficher le nouveau total sans langage de perte. |

## Critères d’acceptation

- Le compteur correspond exactement aux identités actives découvertes.
- Une carte n’est comptée qu’une fois.
- Une carte verrouillée ne révèle pas sa fiche.
- Un changement de traduction ne modifie pas la progression.
- Un ajout de cartes augmente seulement le total.
- Un retrait conserve l’historique de découverte.
- Désinstaller un pack ne supprime pas la bibliothèque par défaut.
- Réinstaller un pack compatible restaure les fiches connues.
- Une collection complète reste jouable.
- Aucune donnée n’est envoyée à un serveur dans le MVP.

## Hors périmètre

- profils locaux multiples ;
- compte et synchronisation ;
- échange de cartes ;
- rareté, monnaie, doublons ou objets ;
- favoris, listes personnalisées et annotations ;
- partage public de progression ;
- récompense de complétion externe au plaisir de collectionner.

## Documents associés

- [DISCOVERY_SYSTEM.md](DISCOVERY_SYSTEM.md)
- [CARD_MODEL.md](CARD_MODEL.md)
- [PACK_SYSTEM.md](PACK_SYSTEM.md)
- [UI_UX.md](UI_UX.md)
- [DECISIONS/0004-local-first-persistence.md](DECISIONS/0004-local-first-persistence.md)
