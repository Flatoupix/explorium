# ADR-0012 — Socle visuel stable et habillage par pack

- Statut : Accepté
- Date : 2026-08-03
- Décideurs : produit et design Explorium

## Contexte

Des collections aussi différentes que Dinosaures et Consoles rétro ont besoin d’une identité propre. Une liberté totale rendrait cependant l’application incohérente et permettrait à un pack de détériorer navigation ou accessibilité.

## Décision

Explorium fournit un socle visuel stable nommé **Expédition contemporaine**. Chaque pack fournit un thème déclaratif limité à des jetons et ressources autorisés.

### Stable

- structure des écrans ;
- navigation ;
- sens et position relative des actions ;
- typographie fonctionnelle ;
- composants accessibles ;
- états de jeu ;
- vocabulaire essentiel.

### Personnalisable

- couleurs d’accent compatibles avec le contraste ;
- textures et fonds ;
- cadre et dos des cartes ;
- illustrations ;
- animations d’ambiance autorisées ;
- sons facultatifs et désactivables.

Les thèmes clair et sombre sont obligatoires. Un pack qui ne fournit pas une variante valide utilise les jetons de repli Explorium.

## Identité initiale

- bleu nuit et ivoire ;
- accents ambre, corail et turquoise ;
- motifs de cartes, boussole, portails et coordonnées ;
- ton chaleureux, moderne et ludique ;
- aucune esthétique scolaire.

## Conséquences

- le contrat de pack doit définir un sous-contrat de thème déclaratif ;
- le validateur contrôle contraste, ressources et valeurs autorisées ;
- aucun pack ne livre de composant ou feuille de style exécutable ;
- changer de pack reste expressif sans imposer un nouvel apprentissage ;
- les captures et tests d’accessibilité couvrent les thèmes clair et sombre des deux packs pilotes.

## Documents liés

- [MVP_SCOPE.md](../MVP_SCOPE.md)
- [UI_UX.md](../UI_UX.md)
- [PACK_SYSTEM.md](../PACK_SYSTEM.md)
- [0002-versioned-declarative-pack-format.md](0002-versioned-declarative-pack-format.md)
