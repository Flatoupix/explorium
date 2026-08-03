# ADR-0007 — Multijoueur local sur appareil partagé

- Statut : Accepté, amendé par ADR-0009
- Date : 2026-08-01
- Décideurs : produit, game design, UX et architecture Explorium

## Contexte

Le PRD demande un mode deux joueurs local où chacun choisit secrètement une carte et où le téléphone est passé. Plusieurs détails doivent être arrêtés : qui répond, comment séparer les plateaux, comment protéger les secrets, quelle conséquence pour une mauvaise proposition et comment reprendre après interruption.

## Forces de décision

- simplicité sur un seul appareil ;
- règles communes avec le solo ;
- réponses exactes ;
- confidentialité d’usage ;
- absence de compte et réseau ;
- comportement sûr en cas d’interruption ;
- plaisir social d’une alternance.

## Options examinées

### Adversaire répond sans vérification

Proche d’un jeu physique, mais permet erreurs et débats. Rejeté comme unique source de vérité.

### Interaction orale avec vérification du moteur

Le joueur pose la question, l’adversaire répond et le moteur confirme à partir du secret. Cette option conserve le dialogue et garantit la cohérence. Retenue.

### Un seul plateau d’élimination partagé

Révélerait le raisonnement de l’adversaire et ne représenterait pas deux recherches. Rejeté.

### Deux plateaux et machine à états

Chaque joueur conserve ses questions et candidates ; l’écran neutre protège les transitions. Retenu.

## Décision

Le mode local utilise :

- un plateau initial commun ;
- deux secrets distincts ;
- deux états de déduction indépendants ;
- une alternance de tours ;
- des questions et réponses orales suivies d’une vérification calculée par le même moteur que le solo ;
- des éliminations manuelles sur chaque plateau ;
- un écran neutre confirmé manuellement à chaque passage ;
- masquage immédiat en arrière-plan ;
- victoire immédiate sur proposition correcte ;
- trois tentatives de proposition conformément à [ADR-0009](0009-three-attempt-proposal-system.md).

Le premier joueur est tiré équitablement ; une revanche alterne le départ.

## Politique remplacée pour les mauvaises propositions

La proposition initiale prévoyait une défaite immédiate. La validation produit a retenu trois tentatives : une erreur consomme une tentative et termine le tour ; la troisième donne la victoire à l’adversaire. ADR-0009 fait autorité sur ce point.

## Protection des secrets

La protection est ergonomique, non cryptographique contre le propriétaire de l’appareil :

- aucune carte dans l’écran de passage ;
- confirmation « Je suis prêt » ;
- aperçu système masqué ;
- retour arrière contrôlé par l’état ;
- abandon lors d’une interruption durable ;
- secrets absents des journaux ;
- lecteur d’écran silencieux sur les données privées hors tour ;
- rappel de sa propre carte protégé.

## Conséquences positives

- interaction sociale et réponses officielles fiables ;
- réutilisation du moteur ;
- aucune connexion ;
- égalité du plateau ;
- historique officiel déterministe pendant la session ;
- règle de fin simple.

## Coûts et conséquences négatives

- nombreux passages de main ;
- confiance nécessaire pour que l’autre détourne le regard ;
- un seul appareil peut être physiquement peu confortable ;
- machine à états plus complexe qu’une simple navigation ;
- besoin de masquer correctement les aperçus Android ;
- bibliothèque commune à l’installation.

## Alternatives futures

Un mode local sur deux appareils ou un mode en ligne pourrait supprimer les passages de main. Il nécessitera transport, autorité, reprise réseau et prévention de triche. Il ne doit pas transformer l’état local en protocole improvisé.

## Tests de validation

- choix des deux secrets sans révélation ;
- sélection identique rejetée sans divulguer le premier choix ;
- arrière-plan pendant chaque état ;
- fermeture pendant réponse, passage ou rappel ;
- lecteur d’écran ;
- mauvaise proposition au premier tour ;
- abandon propre après interruption ou mise à jour ;
- revanche et alternance du départ ;
- observation de parties réelles pour détecter les confusions physiques.

## Conditions de réexamen

Réexaminer l’ergonomie si les tests montrent que le passage de main empêche le plaisir. Conserver le mode demandé ou le simplifier ; ne pas ajouter un service en ligne au MVP pour résoudre ce problème sans nouvelle spécification.

## Documents liés

- [LOCAL_MULTIPLAYER.md](../LOCAL_MULTIPLAYER.md)
- [GAMEPLAY.md](../GAMEPLAY.md)
- [UI_UX.md](../UI_UX.md)
- [0003-structured-deterministic-questions.md](0003-structured-deterministic-questions.md)
- [0008-discovery-unlock-policy.md](0008-discovery-unlock-policy.md)
