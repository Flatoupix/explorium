# Application Explorium

Client Flutter Android d’Explorium. La tranche verticale actuelle couvre le mode Solo avec le pack de développement Dinosaures.

## Fonctionnalités présentes

- plateau aléatoire de 24 cartes parmi 32 ;
- questions structurées en français et en anglais ;
- élimination automatique selon la réponse du spécimen secret ;
- trois propositions maximum ;
- victoire avec révélation et défaite sans révéler le secret ;
- sauvegarde et reprise locale avec SQLite ;
- thèmes clair et sombre ;
- mise en page portrait adaptative téléphone et tablette ;
- pack JSON validé au chargement, sans contenu codé dans le moteur.

[Aperçu du plateau en français](../docs/previews/solo-dinosaures.webp)

Le plateau affiche les 24 cartes sur quatre colonnes en portrait standard. Avec du texte agrandi, le joueur peut parcourir deux colonnes. Toucher une carte permet de proposer un nom, puis de confirmer. L’historique des réponses reste disponible après reprise.

Les questions du pack utilisent le champ facultatif `topic` pour regrouper les choix utiles. Les questions sans catégorie restent accessibles dans « Questions ». Les 32 illustrations WebP générées sont intégrées hors ligne à ce pack de développement. La validation scientifique et éditoriale reste à faire avant certification.

Les 32 prompts de production des illustrations du pack Dinosaures sont regroupés dans [`assets/packs/dinosaurs/VISUAL_PROMPTS.md`](assets/packs/dinosaurs/VISUAL_PROMPTS.md).

## Commandes

```sh
flutter pub get
flutter run
flutter analyze
flutter test
flutter build apk --debug
```

L’APK de développement est produit dans `build/app/outputs/flutter-apk/app-debug.apk`.

## Structure

- `assets/packs/` : contenu déclaratif et médias des packs ;
- `assets/branding/` : fichier maître de l’icône Explorium ;
- `lib/src/domain/` : modèles, validation et moteur indépendant de l’UI ;
- `lib/src/application/` : orchestration d’une partie ;
- `lib/src/infrastructure/` : chargement des packs et persistance SQLite ;
- `lib/src/presentation/` : écrans et composants Flutter ;
- `test/` : validation du contenu, tests du moteur et smoke test UI.
