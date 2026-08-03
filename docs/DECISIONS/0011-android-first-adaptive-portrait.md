# ADR-0011 — Android en priorité, portrait adaptatif

- Statut : Accepté
- Date : 2026-08-03
- Décideurs : produit, design et architecture Explorium

## Contexte

Le produit doit choisir une première surface de livraison afin de concentrer les tests et la finition, sans condamner un portage ultérieur.

## Décision

- Android est la première plateforme livrée.
- Téléphones et tablettes Android sont couverts dès le MVP.
- L’orientation produit est le portrait uniquement.
- La mise en page s’adapte à la largeur et à la densité ; la tablette ne reçoit pas une simple interface téléphonique agrandie.
- Flutter/Dart conserve une trajectoire iOS future, mais iOS n’est pas une cible de sortie du MVP initial.

## Conséquences

- appareils Android téléphone et tablette requis pour les tests ;
- toutes les grilles et fiches sont vérifiées à plusieurs largeurs portrait ;
- l’application verrouille ou guide l’orientation selon les conventions Android validées ;
- aucune optimisation paysage n’entre dans les critères MVP ;
- les adaptateurs restent conçus sans dépendance Android dans le domaine.

## Conditions de réexamen

- ajout d’iOS après stabilisation du MVP ;
- demande d’accessibilité ou d’usage nécessitant le paysage ;
- mesure démontrant qu’un écran critique ne peut être rendu correctement en portrait tablette.

## Documents liés

- [MVP_SCOPE.md](../MVP_SCOPE.md)
- [UI_UX.md](../UI_UX.md)
- [0005-flutter-cross-platform-client.md](0005-flutter-cross-platform-client.md)
