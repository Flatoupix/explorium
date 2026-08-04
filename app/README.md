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

Le visuel de pack est une illustration originale temporaire réutilisée comme placeholder sur les cartes. Les illustrations individuelles et la validation scientifique sont hors de cette première tranche.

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
