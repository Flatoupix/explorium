# Décisions techniques validées

## Statut

Ce document synthétise les choix techniques validés pour le MVP le 2026-08-03. Les décisions structurantes disposent d’un dossier détaillé dans [DECISIONS/](DECISIONS/README.md).

## Méthode de décision

Un choix est évalué selon, dans l’ordre :

1. conformité aux cinq piliers ;
2. séparation moteur/contenu ;
3. simplicité du MVP ;
4. fonctionnement hors ligne ;
5. testabilité et maintenabilité ;
6. qualité Android téléphone/tablette et portabilité iOS future ;
7. capacité d’évolution ;
8. rapidité d’implémentation.

Les statuts possibles sont : proposé, accepté, remplacé, abandonné.

## Synthèse

| Référence | Décision | Statut |
|---|---|---|
| D-001 | Le contenu entre exclusivement par des packs déclaratifs | Accepté |
| D-002 | Le pack est versionné et ne contient aucun code exécutable | Accepté |
| D-003 | Les questions du MVP sont structurées et les réponses déterministes | Accepté |
| D-004 | Le MVP est local-first et ne possède pas de backend | Accepté |
| D-005 | Le client est développé avec Flutter et Dart | Accepté |
| D-006 | Les données persistantes utilisent SQLite ; les médias restent en fichiers | Accepté |
| D-007 | L’application suit un monolithe modulaire avec domaine indépendant | Accepté |
| D-008 | Les identifiants de contenu sont stables, opaques et migrables explicitement | Accepté |
| D-009 | Une version de pack est figée pour toute partie active | Accepté |
| D-010 | Le mode local emploie une machine à états avec écran neutre | Accepté |
| D-011 | La progression appartient à l’installation, sans profil local | Accepté |
| D-012 | Aucune donnée d’utilisation ou de jeu n’est transmise | Accepté |
| D-013 | Les packs officiels sont complètement disponibles hors ligne après installation | Accepté |
| D-014 | Le format sérialisé initial est JSON accompagné de médias et d’un manifeste d’intégrité | Accepté |
| D-015 | Aucun moteur de jeu généraliste n’est utilisé | Accepté |
| D-016 | Le MVP cible Android téléphone/tablette en portrait | Accepté |
| D-017 | Chaque joueur dispose de trois tentatives de proposition | Accepté |
| D-018 | Le MVP accepte uniquement des packs officiels certifiés | Accepté |
| D-019 | Le socle visuel reste stable et les packs fournissent un thème déclaratif | Accepté |

## D-001 — Frontière de contenu par pack

### Décision

Le moteur ne charge de contenu que par un contrat de pack. Les contenus intégrés à l’application utilisent le même contrat que les futurs contenus téléchargés.

### Motivation

Cela garantit qu’un pack officiel ne bénéficie pas d’une voie privilégiée qui deviendrait impossible à généraliser à la communauté.

### Conséquences

- le premier pack nécessite déjà un manifeste et une validation ;
- les écrans ne peuvent pas référencer une collection par nom codé ;
- les tests doivent utiliser plusieurs thèmes ;
- les données de démonstration ne deviennent pas des constantes du moteur.

## D-002 — Format déclaratif sans exécution

### Décision

Un pack contient uniquement données, médias et métadonnées. Il ne fournit ni script, ni composant d’interface, ni expression arbitraire.

### Motivation

La communauté future rendra le contenu non fiable. Une extension exécutable compromettrait sécurité, portabilité et déterminisme.

### Conséquences

- les capacités du format sont volontairement limitées ;
- une nouvelle famille de contenu requiert une évolution versionnée du contrat ;
- les auteurs composent avec des blocs et opérations approuvés.

## D-003 — Questions structurées

### Décision

Les questions sont des entrées éditoriales reliées à un attribut typé et une opération connue. Le texte libre et l’IA sont hors MVP.

### Motivation

Le jeu exige des réponses exactes, explicables, rapides, localisables et hors ligne. Une interprétation probabiliste contredirait cette exigence.

### Conséquences

- le pack doit fournir des formulations complètes ;
- le moteur peut calculer l’élimination automatiquement ;
- le joueur ne formule pas n’importe quelle phrase ;
- une éventuelle saisie naturelle future devra résoudre vers une question structurée sans changer le moteur de vérité.

## D-004 — Local-first sans backend

### Décision

Le MVP n’appelle aucun backend Explorium pour jouer, découvrir ou consulter. La progression et les parties restent locales.

### Motivation

Les fonctionnalités demandées n’exigent ni compte ni synchronisation. Un backend ajouterait coût, vie privée, modes de panne et périmètre.

### Conséquences

- aucun compte ou restauration multi-appareils ;
- les sauvegardes éventuelles dépendent du système ;
- la future synchronisation devra fusionner des identités stables ;
- la logique ne doit pas supposer une connexion future.

## D-005 — Flutter et Dart pour le client

### Décision

Utiliser Flutter comme framework du client Android téléphone/tablette, avec logique de domaine en Dart sans dépendance Flutter. Cette base doit permettre une future version iOS.

### Alternatives considérées

- deux clients natifs : excellente intégration mais duplication prématurée de logique et d’interface ;
- React Native : écosystème solide, mais davantage de variabilité entre couches natives pour un plateau fortement animé ;
- moteur de jeu généraliste : disproportionné pour une application d’interface, accessibilité et contenu éditorial ;
- application web progressive : distribution simple mais intégration et stockage local moins prévisibles pour l’expérience mobile ciblée.

### Motivation

Flutter offre un rendu cohérent, une bonne maîtrise des grilles et animations, une base multiplateforme unique et un support d’accessibilité approprié. Dart permet d’isoler et tester le moteur sans runtime serveur.

### Conditions techniques de maintien du choix

- prototype du plateau à 24 cartes fluide sur appareils de référence ;
- validation lecteur d’écran, taille de texte et réduction des mouvements ;
- validation du stockage local, cycle de vie et masquage d’aperçu ;
- compétence et capacité de maintenance confirmées dans l’équipe.

Si ces conditions échouent pendant la première tranche, le choix doit être rouvert sans changer l’architecture logique.

## D-006 — SQLite et stockage de fichiers

### Décision

SQLite conserve données structurées, transactions, progression, parties et index. Les médias du pack restent dans des répertoires versionnés contrôlés.

### Motivation

La progression et les résultats nécessitent transactions et migrations. Les médias sont mieux servis comme fichiers et caches que comme gros objets en base.

### Conséquences

- le schéma de base possède ses propres migrations distinctes des versions de packs ;
- l’accès passe par des dépôts, pas par l’interface ;
- activation d’un pack et transaction métier doivent être coordonnées ;
- caches de miniatures restent reconstructibles.

## D-007 — Monolithe modulaire

### Décision

Une application, organisée en modules de domaine, d’application, de présentation et d’infrastructure avec dépendances orientées vers le domaine.

### Motivation

Les microservices n’apportent aucun bénéfice à un MVP local. Les frontières modulaires protègent néanmoins l’évolution et les tests.

### Conséquences

- aucun bus ou conteneur de services distribué ;
- contrats internes explicites ;
- tests d’architecture et revues de dépendances ;
- extraction future seulement quand un besoin distant réel apparaît.

## D-008 — Identités stables et migrations explicites

### Décision

Les identifiants ne dérivent pas des noms. Une suppression ne recycle pas l’identité. Fusion, scission ou renommage structurel utilisent une table de migration déclarative.

### Motivation

La collection personnelle doit survivre aux traductions, corrections et évolutions éditoriales.

### Conséquences

- discipline éditoriale dès le premier pack ;
- outils de validation et aperçu de migration ;
- conservation possible d’entrées archivées ou orphelines ;
- aucune heuristique sur les libellés.

## D-009 — Version figée par partie

### Décision

Une partie utilise la même version de gameplay jusqu’à sa terminaison. Une ancienne version est conservée tant qu’une partie active la référence.

### Motivation

Modifier une valeur entre deux questions pourrait rendre l’historique contradictoire ou révéler un secret impossible.

### Conséquences

- plusieurs versions peuvent coexister temporairement sur disque ;
- l’installation doit gérer leur cycle de vie ;
- le nettoyage attend la fin ou l’abandon ;
- l’interface peut différer l’activation visible d’une mise à jour incompatible.

## D-010 — Machine à états du local

### Décision

Le mode local possède des états explicites pour choix secret, passage neutre, tour, réponse, rappel et résolution.

### Motivation

Une simple pile d’écrans serait trop fragile pour protéger deux secrets lors des interruptions et retours arrière.

### Conséquences

- toute transition est validée ;
- l’arrière-plan force l’état visuel neutre ;
- toute interruption durable abandonne la partie locale ;
- des tests de non-divulgation sont obligatoires.

## D-011 — Bibliothèque d’installation

### Décision

Sans compte, la progression est unique pour l’installation. Les noms du mode local ne créent pas de profils.

### Motivation

Des profils locaux augmenteraient navigation, propriété de progression et migrations sans être demandés dans le MVP.

### Conséquences

- une découverte en local rejoint la bibliothèque commune ;
- le produit l’explique clairement ;
- les futurs profils nécessiteront une stratégie d’attribution de l’historique existant.

## D-012 — Aucune transmission de données d’usage au MVP

### Décision

Les diagnostics restent locaux et minimisés. Aucun SDK comportemental tiers, événement analytique ou envoi de donnée de jeu n’est ajouté.

### Motivation

Le produit ne demande pas de compte et vise une expérience de confiance. Une instrumentation distante n’est pas nécessaire pour valider le moteur en tests encadrés.

### Conséquences

- les premiers apprentissages proviennent de tests utilisateurs encadrés ;
- une mesure future nécessite une spécification de finalité, consentement et minimisation ;
- aucune dépendance réseau cachée.

## D-013 — Packs complètement hors ligne

### Décision

Après installation, gameplay, fiches et médias essentiels sont locaux. Seuls les liens externes explicitement signalés nécessitent le réseau.

### Motivation

Une dépendance de média distant dégraderait disponibilité, confidentialité et stabilité éditoriale.

### Conséquences

- taille des packs à contrôler ;
- variantes et compression de médias ;
- distinction claire entre ressource intégrée et lien ;
- aucune lecture audio automatique en streaming.

## D-014 — JSON pour la première sérialisation

### Décision

Le premier format de données sérialisées est JSON, accompagné de fichiers médias et d’un manifeste d’intégrité dans une archive contrôlée.

### Motivation

JSON est portable, lisible par les auteurs, facile à valider par schéma et indépendant du client choisi. Les performances attendues pour les tailles MVP ne justifient pas un format binaire.

### Conséquences

- schéma formel et exemples requis pendant le développement ;
- nombres, encodage et normalisation doivent être stricts ;
- l’archive est extraite dans un espace isolé ;
- une évolution vers un format plus compact reste possible derrière le chargeur de pack.

## D-015 — Pas de moteur de jeu généraliste

### Décision

Le produit est construit comme une application interactive, sans Unity, Unreal ou moteur comparable.

### Motivation

Le cœur est une interface de cartes, de navigation et de contenu accessible. Un moteur généraliste alourdirait taille, intégration mobile et accessibilité sans améliorer la déduction.

### Conséquences

- les animations utilisent le framework d’interface ;
- aucune boucle de rendu temps réel dédiée ;
- les médias et fiches bénéficient des primitives applicatives ;
- ce choix peut être réévalué seulement si la vision de gameplay change, ce que le PRD interdit actuellement.

## D-016 — Android téléphone/tablette en portrait

### Décision

La première livraison cible Android, sur téléphone et tablette, uniquement en portrait. iOS est futur et le paysage hors MVP.

### Conséquences

- grilles adaptatives selon la largeur ;
- appareils téléphone et tablette dans la matrice de tests ;
- aucune logique Android dans le domaine ;
- aucune promesse de finition iOS au lancement.

Décision détaillée : [DECISIONS/0011-android-first-adaptive-portrait.md](DECISIONS/0011-android-first-adaptive-portrait.md).

## D-017 — Trois tentatives

### Décision

Chaque joueur dispose de trois tentatives de proposition par partie. Une erreur consomme une tentative et élimine la carte proposée ; la troisième termine la partie.

### Conséquences

- persistance transactionnelle des tentatives en Solo ;
- fin de tour après une erreur en local ;
- aucune révélation du secret après défaite.

Décision détaillée : [DECISIONS/0009-three-attempt-proposal-system.md](DECISIONS/0009-three-attempt-proposal-system.md).

## D-018 — Packs certifiés uniquement

### Décision

Le MVP refuse tout pack qui n’est pas certifié par Explorium ou dont l’intégrité ne correspond pas à sa certification.

### Conséquences

- vérification avant installation ;
- identité de développement distincte ;
- restauration de progression uniquement avec une identité certifiée compatible ;
- communauté différée.

Décision détaillée : [DECISIONS/0010-certified-official-packs-only.md](DECISIONS/0010-certified-official-packs-only.md).

## D-019 — Socle stable, thème de pack déclaratif

### Décision

Explorium conserve navigation et composants. Les packs ne personnalisent que des jetons, ressources et ambiances autorisés, avec variantes claire et sombre.

### Conséquences

- aucun composant ou style exécutable dans un pack ;
- validation du contraste ;
- repli sur le thème « Expédition contemporaine » ;
- identité de collection sans rupture d’ergonomie.

Décision détaillée : [DECISIONS/0012-stable-shell-pack-theming.md](DECISIONS/0012-stable-shell-pack-theming.md).

## Décisions intentionnellement différées

Les décisions suivantes ne sont pas nécessaires au MVP et ne doivent pas être prises prématurément :

- fournisseur cloud ;
- protocole et architecture du mode en ligne ;
- système d’identité ;
- base de données serveur ;
- modération et distribution communautaire ;
- outils et format d’édition visuelle des packs ;
- modèle économique ;
- analytique de production ;
- synchronisation et résolution des conflits entre appareils.

Le contrat de pack et les identités stables préparent ces sujets sans les implémenter.

## Processus de changement

Toute modification structurante après validation doit :

1. identifier la décision concernée ;
2. décrire le problème réel rencontré ;
3. comparer les options à la vision ;
4. créer ou remplacer un ADR ;
5. mettre à jour les documents affectés ;
6. définir une migration si des données existent ;
7. obtenir validation avant implémentation.

Une contrainte de bibliothèque ou de délai ne justifie pas une exception thématique dans le moteur.
