# Système de découverte

## Intention

La découverte transforme une identification réussie en moment de curiosité. Elle relie la partie à la bibliothèque personnelle sans interrompre le plaisir par une obligation pédagogique.

Une découverte est un état durable local : la carte est désormais connue dans la progression de l’appareil et sa fiche complète peut être consultée.

## Principes

1. La découverte récompense une identification correcte.
2. Voir une carte sur le plateau ou lors d’une défaite ne suffit pas à la débloquer.
3. Une carte ne peut être nouvellement découverte qu’une seule fois par progression locale.
4. La fiche est proposée après découverte, jamais imposée.
5. La découverte ne donne ni monnaie, ni rareté, ni avantage de gameplay.
6. Le contenu documentaire n’intervient jamais avant la résolution de la partie.
7. Le déblocage est enregistré avant l’animation de célébration.
8. La progression survit à la mise à jour ou désinstallation du pack, dans les limites des identités stables.

## Sources de découverte dans le MVP

### Solo

Une proposition correcte débloque la carte secrète si elle ne l’était pas déjà.

Une proposition incorrecte consomme une tentative mais ne révèle pas la réponse et ne débloque pas la fiche. Après la troisième erreur, le secret reste entièrement caché. Une fiche déjà débloquée auparavant demeure consultable depuis la bibliothèque, mais aucun raccourci vers elle n’est affiché depuis cette défaite.

### Deux Joueurs Local

Le joueur qui identifie correctement la carte secrète adverse la débloque dans la bibliothèque locale de l’appareil.

Si la partie se termine parce qu’un joueur a consommé sa troisième tentative sur une mauvaise proposition, le gagnant par défaut ne débloque rien : il n’a pas effectué l’identification correcte.

Comme le MVP ne possède pas de comptes ou profils locaux, la bibliothèque appartient à l’installation, pas à une personne nommée. Ce compromis est explicite et évite de construire un système de profils hors périmètre.

### Sources exclues

- simple consultation de la liste verrouillée ;
- présence sur un plateau ;
- défaite, qui conserve le secret ;
- abandon ;
- import ou mise à jour d’un pack ;
- action administrative cachée dans le produit public ;
- lecture d’un lien ou média externe.

## États d’une carte

| État | Signification | Fiche |
|---|---|---|
| Inconnue | Jamais identifiée correctement dans cette progression | verrouillée |
| Découverte non célébrée | Déblocage enregistré, écran de découverte pas encore acquitté | accessible après reprise du résultat |
| Découverte | Déblocage célébré ou acquitté | accessible |
| Archivée découverte | Carte retirée des nouveaux plateaux, découverte conservée | accessible si ressources disponibles |
| Indisponible découverte | Identité conservée, ressources absentes | notice locale, pas de contenu inventé |

« Vue », « rencontrée » ou « favorite » ne sont pas des états du MVP.

## Transaction de déblocage

Lors d’une identification correcte, le système effectue une opération logique atomique :

1. vérifier le résultat de la partie ;
2. vérifier l’identité et la version du pack ;
3. rechercher l’état de la carte ;
4. si inconnue, créer l’enregistrement de découverte ;
5. mettre à jour la projection de progression de la collection ;
6. marquer le résultat comme traité ;
7. rendre disponible l’écran approprié.

L’opération est idempotente. La répéter avec le même résultat ne crée pas une seconde découverte et n’incrémente pas le compteur.

La date locale de première découverte peut être conservée à titre informatif. Elle n’est ni une preuve distante, ni une donnée de classement.

## Écran « Nouvelle découverte »

### Objectif émotionnel

Faire ressentir que le joueur a trouvé quelque chose, sans transformer la célébration en récompense artificielle.

### Contenu minimum

- mention « Nouvelle découverte » ;
- nom de la carte ;
- visuel principal ;
- progression mise à jour de la collection ;
- une accroche documentaire courte facultative ;
- action principale « Découvrir la fiche » ;
- action secondaire « Plus tard » ou « Rejouer ».

### Comportement

- l’animation est courte et désactivable selon la préférence de mouvement ;
- aucun coffre, monnaie, rareté ou compte à rebours ;
- aucune lecture obligatoire ;
- fermer l’écran ne retire pas la découverte ;
- une fermeture de l’application reprend sur le résultat tant qu’il n’a pas été acquitté ;
- après acquittement, la fiche reste disponible depuis la collection.

## Carte déjà découverte

Une nouvelle victoire sur une carte connue affiche une résolution plus légère :

- statut « Retrouvée » ou équivalent ;
- accès direct à la fiche ;
- progression inchangée ;
- possibilité immédiate de rejouer.

Le produit ne simule pas une récompense de duplication et n’introduit pas de conversion en points.

## Mystère après défaite

Après la troisième proposition incorrecte, l’écran ne montre ni le nom, ni le visuel, ni la fiche de la carte secrète. Le mystère conservé donne une raison claire de rejouer et réserve toute révélation à une identification correcte.

L’écran ne qualifie pas le résultat d’échec de connaissance. Il rappelle simplement que les trois tentatives ont été utilisées et propose une revanche sans pénalité persistante.

## Fiche découverte

La fiche est un espace de consultation volontaire distinct du plateau. Elle peut présenter les blocs déclarés par la carte : visuel, description, caractéristiques, anecdotes, galerie, audio et liens.

Règles :

- aucune question de contrôle de lecture ;
- aucun temps minimal ;
- aucune progression attribuée au défilement ;
- sons lancés seulement sur action ;
- liens externes signalés ;
- médias avec crédits accessibles ;
- retour clair vers la collection ou la prochaine partie.

## Gestion des mises à jour

### Enrichissement de fiche

La carte reste découverte et bénéficie du nouveau contenu.

### Renommage ou nouvelle traduction

La découverte est reliée à l’identifiant, donc inchangée.

### Ajout de cartes

Les nouvelles cartes commencent inconnues. Le nombre connu reste stable, le total augmente.

### Retrait

La découverte historique reste enregistrée. Si les ressources sont encore disponibles et leur licence le permet, la fiche peut être marquée archivée. Sinon, une entrée minimale indique qu’une découverte historique n’est plus disponible.

### Migration d’identité

La règle déclarative du pack est appliquée une seule fois et enregistrée. Une migration ambiguë n’est pas automatique.

## Suppression de données

Le joueur peut remettre à zéro une collection ou toute la progression depuis un réglage explicite. Cette action :

- demande confirmation ;
- indique son caractère irréversible en l’absence de sauvegarde ;
- ne désinstalle pas le pack ;
- n’affecte pas les autres collections lors d’une remise à zéro ciblée ;
- supprime les découvertes et résultats associés selon une politique documentée.

La désinstallation d’un pack, à elle seule, ne supprime pas la progression.

## Vie privée

Le MVP conserve les découvertes sur l’appareil. Il n’envoie pas l’historique à un serveur et ne crée pas de profil comportemental.

Les sauvegardes automatiques de la plateforme peuvent inclure la base locale selon les réglages du système. Cette réalité doit être décrite dans la politique de confidentialité, sans promettre une synchronisation produit.

## Cas limites

| Cas | Règle |
|---|---|
| Application fermée juste après victoire | La découverte est déjà enregistrée ; le résultat reprend. |
| Résultat traité deux fois | L’idempotence empêche le doublon. |
| Pack désinstallé avant célébration | L’identité reste découverte ; la fiche attend la réinstallation. |
| Carte retirée pendant une partie | La version figée termine la partie, puis applique la politique de migration. |
| Horloge de l’appareil modifiée | La date affichée peut changer d’ordre, mais le statut de découverte reste valide. |
| Deux parties historiques restaurées pour la même carte | La première découverte logique gagne ; le compteur reste unique. |
| Progression corrompue | Ne pas inventer de déblocage ; proposer restauration ou réinitialisation ciblée. |

## Critères d’acceptation

- Une identification correcte d’une carte inconnue augmente la collection exactement d’une unité.
- Répéter ou restaurer le même résultat ne double pas la progression.
- Gagner sur une carte connue ne change pas le compteur.
- Perdre ne révèle ni l’identité, ni le visuel, ni la fiche de la carte secrète.
- Fermer l’écran de célébration n’annule jamais le déblocage.
- La fiche est facultative et ne conditionne aucune action de jeu.
- Une mise à jour de texte ou de média conserve le statut.
- Une désinstallation conserve les identités découvertes.
- Le MVP n’envoie aucune découverte à un service distant.

## Documents associés

- [SOLO_MODE.md](SOLO_MODE.md)
- [LOCAL_MULTIPLAYER.md](LOCAL_MULTIPLAYER.md)
- [COLLECTION_SYSTEM.md](COLLECTION_SYSTEM.md)
- [CARD_MODEL.md](CARD_MODEL.md)
- [UI_UX.md](UI_UX.md)
