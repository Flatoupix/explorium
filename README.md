# Explorium

> Chaque collection devient un terrain de déduction. Chaque partie devient une découverte.

Explorium est une plateforme de découverte utilisant un gameplay de déduction. Le joueur observe un plateau, pose des questions, élimine des cartes et construit progressivement une collection personnelle de connaissances.

## État du projet

La vision, le périmètre MVP et les décisions d’architecture ont été validés le 2026-08-03. La première tranche verticale Android est maintenant disponible dans [`app/`](app/README.md).

Cette tranche permet de lancer une partie Solo Dinosaures, poser des questions structurées, éliminer automatiquement les cartes, effectuer jusqu’à trois propositions et reprendre une partie sauvegardée localement.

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

## Vérifier la déduction

Sur Android, commencez une partie solo Dinosaures. Posez une question qui élimine des cartes, quittez la partie puis reprenez-la. Comparez les cartes restantes avant et après la reprise. Ce parcours relie les [règles du solo](docs/SOLO_MODE.md) à la sauvegarde locale.

La répartition des contributions humaines et de l’IA sur cette tranche reste à préciser.

## Périmètre cible du MVP

La liste suivante décrit le périmètre décidé. La tranche disponible est détaillée en début de page.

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

Le pack Dinosaures actuel est explicitement marqué `development` : ses 32 fiches, critères scientifiques et visuels individuels doivent encore passer la validation éditoriale avant certification.
