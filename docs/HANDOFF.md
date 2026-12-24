# Handoff Explorium · Solo et direction visuelle

**Branche de travail** · `feature/visual-redesign` · [Code de référence `ac36ed4`](https://github.com/Flatoupix/explorium/tree/ac36ed41d653d4f1339f2baf0db68d0cb59ec736/app) · [Planches et index des fichiers](visuels/README.md) · [Lancement](../app/README.md)

**À conserver** · Un jeu simple, épuré et ludique. On doit pouvoir reconnaître les cartes, comparer les choix et comprendre ce qui vient de disparaître en regardant le plateau. L’anecdote arrive après une bonne déduction. Les trois packs partagent les mêmes gestes.

| Animaux · choisir un habitat | Dinosaures · choisir un régime | Objets · choisir une couleur |
|:---:|:---:|:---:|
| ![Trois choix illustrés pour l’habitat](visuels/ecrans/habitat.png) | ![Carnivore ou herbivore](visuels/ecrans/regime.png) | ![Cinq pastilles de couleur avec leur nom](visuels/ecrans/couleur.png) |

**Prochaine vérification recommandée** · Sur un téléphone Android, comparer les trois packs en portrait, en particulier les noms longs de dinosaures. Vérifier le cadrage, le contraste et la taille des zones tactiles avant de figer les illustrations. Le retour sur le premier rendu web concernait surtout les dinosaures.

## Parcours Solo

Captures de la démo Flutter Web en français, sous Chromium, format 390 × 844. Les écrans ci-dessous suivent une seule partie. La carte choisie par le jeu est le renard. La proposition correcte a été sélectionnée pour montrer la séquence de victoire.

| 1 · Choisir son pack | 2 · Ouvrir le guide avec « ? » | 3 · Observer les 24 cartes |
|:---:|:---:|:---:|
| ![Accueil et trois packs](visuels/ecrans/accueil.png) | ![Première des quatre étapes](visuels/ecrans/guide.png) | ![Plateau avant déduction](visuels/ecrans/plateau.png) |

Le jeu choisit le secret en Solo. Le choix initial d’une carte par le joueur et le passage du téléphone relèvent du [mode local à deux](LOCAL_MULTIPLAYER.md), encore à développer. « Continuer » laisse au joueur le temps de lire la réponse.

| 4 · Habitat → Mer | 5 · Lire la réponse | 6 · Vérifier l’historique |
|:---:|:---:|:---:|
| ![Boutons avec pictos et libellés courts](visuels/ecrans/habitat.png) | ![Non, sept cartes éliminées](visuels/ecrans/reponse.png) | ![Question et réponse dans l’historique](visuels/ecrans/historique.png) |

Les sept cases éliminées restent au même endroit. On peut annuler une sélection avant de confirmer. Une mauvaise proposition élimine la carte et coûte un essai. Après trois erreurs, le jeu garde le secret.

| 7 · Sélectionner | 8 · Confirmer | 9 · Découvrir |
|:---:|:---:|:---:|
| ![Le renard est sélectionné](visuels/ecrans/selection.png) | ![Confirmation avant de compter une tentative](visuels/ecrans/confirmation.png) | ![Victoire et anecdote sur la queue du renard](visuels/ecrans/victoire.png) |

[Retour à l’accueil avec 1/32](visuels/ecrans/retour.png) · [Fiche conservée dans Mes découvertes](visuels/ecrans/collection.png) · [Autre exemple de plateau, Objets](visuels/ecrans/objets.png)

## Direction graphique

- **Cartes** · Une silhouette entière, un décor simple, des couleurs franches et un nom clair posé sur un bandeau sombre. Évaluer chaque dessin à la taille d’une carte. Les détails doivent aider à répondre aux questions.
- **Questions** · Les catégories au bas du plateau ouvrent des choix illustrés. Un dessin par idée, un libellé court juste dessous. Garder la couleur écrite en toutes lettres. La question entière reste disponible dans l’infobulle, la lecture accessible, la réponse et l’historique.
- **Élimination** · Une croix remplace l’image. La case s’atténue et rétrécit légèrement pendant 280 ms. Le réglage de réduction des animations supprime cette transition. La position des autres cartes reste stable.
- **Découverte** · Laisser respirer l’illustration gagnante, le nom et l’anecdote. Les dinosaures ont aussi des pastilles de caractéristiques. « Mes découvertes » regroupe les fiches gagnées du pack sélectionné.
- **Origine** · Les références fournies par le porteur du projet ont guidé le déroulé et la simplification. Les dessins et pictos ont été générés pour Explorium. Les photos et captures du jeu de référence restent hors du dépôt. La [première piste naturaliste](visuels/README.md#première-piste-graphique) est archivée pour l’historique.

### Repères Flutter

| Élément | Valeurs actuelles |
|---|---|
| Fonds de pack | Animaux `#FFA786` · Dinosaures `#80D9EA` · Objets `#C6B5F7` |
| Plateau | Encre `#003D40` · bandeau `#002C30` · ivoire `#FFF1D5` · sélection `#FFBF49` |
| Accueil | Sélection `#D9F6FC` avec contour `#09B2C7` · action principale `#624780` |
| Dialogue | Fond `#EEF5FC` · boutons blancs · texte `#243247` · fermeture `#BD5454` |
| Grille | 4 × 6 en portrait standard, 2 colonnes avec texte agrandi, 6 si la zone du plateau est très large. Gouttières de 5 pixels logiques, rayon de 11. Image en `BoxFit.contain`. |
| Choix | Picto de 62 pixels logiques, texte gras de 15, rayon de 18. Deux colonnes dès 252 pixels disponibles si le texte le permet, une sinon. |

Les valeurs du plateau se trouvent dans [solo_game_screen.dart](../app/lib/src/presentation/solo/solo_game_screen.dart). Le [thème global](../app/lib/src/core/theme/explorium_theme.dart) et les accents du JSON ne pilotent pas tous ces styles. Pour ajouter une ambiance, vérifier aussi le fond choisi par identifiant de pack.

## Inventaire pour la reprise

| Pack de développement | Cartes | Questions | Fichiers |
|---|---:|---:|---|
| Animaux | 32 | 25 | [JSON](../app/assets/packs/animals/pack.json) · [Images](../app/assets/packs/animals/images/) |
| Dinosaures | 32 | 18 | [JSON](../app/assets/packs/dinosaurs/pack.json) · [Images](../app/assets/packs/dinosaurs/images/) |
| Objets | 32 | 26 | [JSON](../app/assets/packs/objects/pack.json) · [Images](../app/assets/packs/objects/images/) |

Chaque carte possède une anecdote en français et en anglais. Le tirage du [moteur Solo](../app/lib/src/domain/solo/solo_game_engine.dart) inclut les huit cartes absentes du plateau précédent et change le secret si la partie précédente est disponible. Les deux plateaux ont alors 16 cartes en commun. Après fermeture et relance, une partie terminée n’est plus disponible pour ce calcul.

### Modifier une illustration ou ajouter un pack

1. Localiser le dessin dans [l’index des huit planches](visuels/README.md). Les PNG de travail restent dans la documentation. Seuls les médias déclarés dans [pubspec.yaml](../app/pubspec.yaml) partent avec l’app.
2. Préserver les identifiants des cartes et vérifier les attributs visibles, les noms et `fact` dans les deux langues. En cas de changement incompatible, examiner `packVersion` et la reprise avec le [contrôleur](../app/lib/src/application/solo_game_controller.dart).
3. Pour chaque question, vérifier `topic`, `attributeId`, les libellés complets, les [traductions de catégorie](../app/lib/src/core/localization/app_strings.dart) et [QuestionPicture](../app/lib/src/presentation/solo/question_picture.dart). Le rendu utilise [32 pictos dédiés](../app/assets/pictograms/), des exemples issus des cartes et des pastilles dessinées en Flutter. Les raccourcis sont indexés par identifiant de question partagé entre packs. Éviter les collisions de sens.
4. Pour un pack supplémentaire, déclarer les ressources et l’ajouter à la liste de [main.dart](../app/lib/main.dart). Adapter les icônes de catégories et le fond du plateau. Étendre [les tests de packs](../app/test/packs_test.dart). Le [validateur](../app/lib/src/domain/pack/pack_validator.dart) détecte les cartes impossibles à départager.
5. Contrôler une partie gagnée, une défaite, la reprise et la collection. La sauvegarde se fait par pack dans [SQLite](../app/lib/src/infrastructure/persistence/sqlite_solo_game_repository.dart) sur Android et dans le [stockage local du navigateur](../app/lib/src/infrastructure/persistence/browser_repository.dart) sur le Web. Les découvertes sont locales à l’appareil ou à l’origine du site.

## Vérification et travail restant

Les commandes suivantes se lancent depuis `app/` avec Flutter stable et un SDK Dart compatible avec `pubspec.yaml`.

```sh
flutter pub get
flutter test
flutter analyze --no-fatal-infos
flutter build web --no-web-resources-cdn
python3 -m http.server 3000 --directory build/web --bind 127.0.0.1
```

Ouvrir [la version locale](http://127.0.0.1:3000/) dans un navigateur en français. La démo des captures force le français. L’application du dépôt suit la langue du système. Le lien privé de la VM est temporaire.

- **Dernière vérification** · Sur une copie de `ac36ed4` avec Flutter 3.50.3 et Dart 3.14.3, les 12 tests passent. L’analyse signale neuf avis de dépréciation liés à Flutter, sans erreur. `flutter pub get --offline` a ajusté huit dépendances dans la copie de test. Le fichier de verrouillage du dépôt est inchangé.
- **Tests** · [Scénarios d’interface](../app/test/widget_test.dart) sur 320 × 568, 390 × 844 et 768 × 1024 pour le plateau Dinosaures. Les tests de packs vérifient les ressources, les anecdotes et 20 transitions de plateau par pack. Ces tests ne valident pas la justesse scientifique.
- **Android** · Installer ou utiliser un SDK Android configuré, puis lancer `flutter build apk --debug`. Vérifier sur appareil les noms longs, le texte agrandi, le mode sombre, la reprise SQLite et la migration d’une installation existante. Aucune validation sur appareil Android n’est consignée pour cette branche.
- **Contenu** · Revoir chaque triplet illustration, attributs et anecdote avant certification. Vérifier en priorité les critères de couleur, les détails anatomiques et les pictos qui montrent un exemple. Les trois packs sont marqués `development`.
- **Périmètre** · Le [MVP cible](MVP_SCOPE.md) mentionne Consoles rétro et le mode Deux Joueurs Local. Ces chantiers restent ouverts. Les packs Animaux et Objets sont jouables sur cette branche. Le [guide UI/UX](UI_UX.md) décrit également des écrans cibles au-delà de cette version.

## Historique de la branche

- [acf2bf5](https://github.com/Flatoupix/explorium/commit/acf2bf51357bfb0c74b1ebee17ad42a18e48df9a) · Première refonte du Solo Dinosaures.
- [4a31bec](https://github.com/Flatoupix/explorium/commit/4a31bec2ac4f563a7a32a176bc43af219384e844) · Trois packs, rotation, affichage des réponses, découvertes et support web.
- [ac36ed4](https://github.com/Flatoupix/explorium/commit/ac36ed41d653d4f1339f2baf0db68d0cb59ec736) · Choix illustrés et libellés courts.
