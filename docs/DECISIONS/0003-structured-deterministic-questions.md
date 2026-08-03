# ADR-0003 — Questions structurées et réponses déterministes

- Statut : Accepté
- Date : 2026-08-01
- Décideurs : produit, game design et architecture Explorium

## Contexte

Le PRD indique que le joueur pose des questions et que le moteur répond. Cette formulation laisse plusieurs interprétations : texte libre, dialogue vocal, questions prédéfinies ou sélection d’attributs.

La déduction exige que les réponses soient justes, compréhensibles et identiques entre solo et multijoueur. Le produit doit également fonctionner hors ligne et dans plusieurs langues.

## Forces de décision

- priorité à la déduction ;
- réponse exacte et explicable ;
- moteur universel ;
- fonctionnement hors ligne ;
- localisation de qualité ;
- simplicité du MVP ;
- accessibilité ;
- prévention des ambiguïtés éditoriales.

## Options examinées

### Texte libre interprété par règles

Peu robuste face aux formulations, synonymes et langues. Le moteur devrait connaître du vocabulaire thématique ou une grammaire complexe. Rejeté.

### Texte libre interprété par modèle d’IA

Expérience conversationnelle séduisante, mais réponses probabilistes, dépendance réseau possible, coûts, latence et difficulté d’expliquer une élimination. Cette option rapprocherait aussi le produit d’Akinator, explicitement exclu. Rejetée pour le MVP.

### Questions entièrement imposées par le moteur

Simple, mais le joueur perd le choix qui constitue la déduction. Rejetée.

### Catalogue de questions structurées choisi par le joueur

Le pack fournit formulations et liaisons à des attributs typés ; le joueur conserve le choix et le moteur calcule exactement. Retenu.

## Décision

Dans le MVP, le joueur sélectionne une question localisée fournie par le pack. Chaque question référence un attribut typé, une opération autorisée et éventuellement une valeur cible. Le résultat visible est binaire : « Oui » ou « Non ».

Le moteur compare la réponse du secret à celle de chaque candidate et élimine automatiquement les incompatibles.

Une valeur absente n’est jamais transformée en « Non ». Une question dont les données ne sont pas complètes est invalide pour le plateau.

## Conséquences positives

- réponses déterministes ;
- historique explicable ;
- élimination automatique sûre ;
- aucun réseau ;
- formulation grammaticale maîtrisée par le pack ;
- tests exhaustifs possibles ;
- même moteur en solo et local ;
- contenu non fiable limité à des opérations connues.

## Coûts et conséquences négatives

- expression du joueur plus contrainte ;
- l’auteur doit rédiger et traduire les questions ;
- longues listes à organiser dans certains packs ;
- les opérations doivent couvrir suffisamment de thèmes sans devenir un langage ;
- le produit doit bien communiquer que choisir une question est le cœur du jeu.

## Décisions complémentaires

- pas de réponse « Inconnu » en partie MVP ;
- pas de classement automatique par efficacité ;
- une question sans pouvoir discriminant sur les candidates n’est pas proposée ;
- une seule candidate restante n’entraîne pas de victoire automatique ;
- le joueur confirme toujours sa proposition ;
- les textes documentaires ne peuvent pas servir de questions.

## Possibilité future

Une saisie textuelle ou vocale pourrait plus tard agir comme raccourci vers une question structurée existante. Le système devrait afficher l’interprétation et demander confirmation. La réponse continuerait d’être calculée par le moteur structuré.

Cette évolution ne doit pas devenir un moteur conversationnel autonome ni modifier la vérité du pack.

## Tests de validation

- mêmes données et question produisent toujours la même réponse ;
- toute élimination peut être reconstruite depuis l’historique ;
- traduire un libellé ne change pas la réponse ;
- attribut absent bloque la validation ;
- questions inutiles disparaissent du catalogue courant ;
- lecteurs d’écran annoncent question, réponse et nombre restant dans l’ordre.

## Conditions de réexamen

Réexaminer l’ergonomie du catalogue si les tests montrent une surcharge. Ne pas réexaminer le déterminisme sans changement explicite de la vision produit.

## Documents liés

- [GAMEPLAY.md](../GAMEPLAY.md)
- [PACK_SYSTEM.md](../PACK_SYSTEM.md)
- [VISION.md](../VISION.md)
