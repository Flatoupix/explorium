# Registre des décisions d’architecture

## Rôle

Ce dossier conserve le contexte, les options et les conséquences des décisions qui structurent Explorium. Il évite que des choix importants deviennent des conventions implicites ou soient remis en cause sans comprendre leur raison d’origine.

Les documents présents sont des Architecture Decision Records, abrégés ADR. Ils complètent [TECH_DECISIONS.md](../TECH_DECISIONS.md), qui fournit la synthèse courante.

## Statuts

- Proposé : décision rédigée, en attente de validation.
- Accepté : décision validée et applicable.
- Remplacé : une décision ultérieure prend le relais ; l’historique reste conservé.
- Abandonné : option étudiée mais non retenue avant application.
- Déprécié : encore présent pendant une transition, mais destiné à disparaître.

Les décisions initiales ont été validées le 2026-08-03. Les ADR remplacés ultérieurement resteront dans ce registre avec leur historique.

## Index

| ADR | Sujet | Statut |
|---|---|---|
| [0001](0001-data-driven-pack-boundary.md) | Frontière data-driven entre moteur et contenu | Accepté |
| [0002](0002-versioned-declarative-pack-format.md) | Format de pack déclaratif et versionné | Accepté |
| [0003](0003-structured-deterministic-questions.md) | Questions structurées et réponses déterministes | Accepté |
| [0004](0004-local-first-persistence.md) | Persistance locale sans backend MVP | Accepté |
| [0005](0005-flutter-cross-platform-client.md) | Flutter/Dart comme client multiplateforme | Accepté |
| [0006](0006-stable-identities-and-content-migrations.md) | Identités stables et migrations de contenu | Accepté |
| [0007](0007-local-multiplayer-on-shared-device.md) | Multijoueur local sur appareil partagé | Accepté, amendé par ADR-0009 |
| [0008](0008-discovery-unlock-policy.md) | Politique de déblocage des découvertes | Accepté, amendé par ADR-0009 |
| [0009](0009-three-attempt-proposal-system.md) | Trois tentatives de proposition | Accepté |
| [0010](0010-certified-official-packs-only.md) | Packs officiels certifiés uniquement | Accepté |
| [0011](0011-android-first-adaptive-portrait.md) | Android en priorité, portrait adaptatif | Accepté |
| [0012](0012-stable-shell-pack-theming.md) | Socle visuel stable et habillage par pack | Accepté |

## Quand créer un ADR

Un ADR est requis lorsqu’un choix :

- affecte plusieurs modules ;
- contraint durablement un format ou une plateforme ;
- change un invariant produit ;
- introduit une migration de données ;
- possède plusieurs options raisonnables avec des compromis ;
- modifie sécurité, confidentialité ou fonctionnement hors ligne ;
- prépare une évolution sans devoir l’implémenter immédiatement.

Une préférence de style locale ou un détail réversible n’exige pas d’ADR.

## Règles de modification

Un ADR accepté ne doit pas être réécrit pour faire disparaître son historique. Une correction typographique est permise ; un changement de décision crée un nouvel ADR qui référence celui qu’il remplace.

Avant implémentation d’un changement :

1. décrire le problème observé ;
2. vérifier la conformité à [VISION.md](../VISION.md) ;
3. comparer les options ;
4. documenter les migrations et risques ;
5. mettre à jour les spécifications concernées ;
6. obtenir validation.

## Modèle attendu

Chaque ADR contient : titre, statut, contexte, forces de décision, options, décision, conséquences positives et négatives, risques, garde-fous, conditions de réexamen et documents liés.

## Autorité

En cas de conflit :

1. le PRD fondateur et [VISION.md](../VISION.md) priment ;
2. une spécification fonctionnelle validée prime sur un détail d’ADR ;
3. l’ADR accepté le plus récent remplace explicitement l’ancien ;
4. aucune contrainte d’implémentation ne peut justifier une exception thématique dans le moteur.
