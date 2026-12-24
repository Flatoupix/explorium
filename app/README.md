# Application Explorium

Le mode Solo propose Animaux, Dinosaures et Objets sur Android et dans le navigateur. Les trois packs de développement comptent chacun 32 cartes illustrées et des anecdotes en français et en anglais.

## Une partie

Choisis un pack puis lance une partie. Le jeu sélectionne une carte mystère parmi 24. Pose des questions par catégorie, lis la réponse puis touche « Continuer ». Les cartes éliminées gardent leur place. Touche une carte et confirme ta proposition. Tu as trois essais. Une victoire enregistre la fiche dans « Mes découvertes » du pack. Une défaite garde la réponse secrète.

En rejouant, les huit cartes absentes du plateau précédent reviennent en priorité et la carte mystère change. Le tirage s’appuie sur la partie en mémoire ou sur la sauvegarde active du pack. Chaque pack a sa propre sauvegarde. SQLite sur Android et le stockage local du navigateur conservent les parties en cours et les découvertes.

[Parcours illustré et notes de reprise](../docs/HANDOFF.md) · [Aperçu du plateau Animaux](../docs/previews/solo-animaux.webp)

Le champ facultatif `topic` regroupe les questions et `fact` fournit l’anecdote localisée. Les illustrations WebP sont intégrées à l’application. La validation scientifique et éditoriale reste à faire avant certification.

## Version web

Depuis `app/`, exécuter `flutter pub get` puis `flutter build web --no-web-resources-cdn`. Servir `build/web` avec un serveur HTTP.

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
