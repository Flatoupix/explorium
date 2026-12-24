# Explorium

> Chaque collection devient un terrain de déduction. Chaque partie devient une découverte.

Explorium est une plateforme de découverte utilisant un gameplay de déduction. Le joueur observe un plateau, pose des questions, élimine des cartes et construit progressivement une collection personnelle de connaissances.

## État du projet

[**Handoff visuel et technique**](docs/HANDOFF.md) · [Planches des cartes et pictogrammes](docs/visuels/README.md) · [Guide de lancement](app/README.md)

Le Solo propose trois packs de développement, Animaux, Dinosaures et Objets. Chaque partie présente 24 des 32 cartes du pack. Les questions illustrées guident la déduction et les victoires enrichissent « Mes découvertes ». La version web permet de tester le parcours. La compilation Android de cette refonte reste à vérifier.

## Lancer l’application

Prérequis : Flutter stable et une cible Android disponible.

```sh
cd app
flutter pub get
flutter run
```

Contrôles du projet :

```sh
cd app
flutter analyze
flutter test
flutter build apk --debug
```

## MVP validé

- Android en priorité, téléphone et tablette, portrait.
- Flutter et Dart.
- Fonctionnement entièrement hors ligne, sans compte ni backend.
- Mode Solo avec élimination automatique et sauvegarde.
- Mode Deux Joueurs Local avec élimination manuelle et interaction orale vérifiée par l’application.
- Trois tentatives de proposition.
- Collection unique par appareil.
- Packs officiels certifiés uniquement.
- Deux packs pilotes de 32 cartes : Dinosaures et Consoles rétro.
- Français et anglais.

## Documentation

- [Périmètre MVP validé](docs/MVP_SCOPE.md)
- [Vision](docs/VISION.md)
- [Gameplay](docs/GAMEPLAY.md)
- [Mode Solo](docs/SOLO_MODE.md)
- [Deux Joueurs Local](docs/LOCAL_MULTIPLAYER.md)
- [Système de packs](docs/PACK_SYSTEM.md)
- [Modèle de carte](docs/CARD_MODEL.md)
- [Découverte](docs/DISCOVERY_SYSTEM.md)
- [Collection personnelle](docs/COLLECTION_SYSTEM.md)
- [UI et UX](docs/UI_UX.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Décisions techniques](docs/TECH_DECISIONS.md)
- [Roadmap](docs/ROADMAP.md)
- [Registre des ADR](docs/DECISIONS/README.md)

## Principe d’architecture

Le moteur ne connaît aucun thème. Collections, cartes, attributs, questions, textes et médias proviennent de packs déclaratifs versionnés. Ajouter un nouveau pack ne doit pas nécessiter une modification du moteur.

Les trois packs sont marqués `development`. Les fiches, les critères et les illustrations restent à valider avant certification.
