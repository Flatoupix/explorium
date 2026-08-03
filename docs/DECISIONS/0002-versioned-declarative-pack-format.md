# ADR-0002 — Format de pack déclaratif et versionné

- Statut : Accepté
- Date : 2026-08-01
- Décideurs : architecture et chaîne de contenu Explorium

## Contexte

Un futur auteur communautaire ne peut pas être considéré comme une source de code fiable. En même temps, les packs doivent décrire des attributs, questions, cartes, médias et fiches assez riches pour des thèmes variés.

Le contrat doit être portable entre client, validateur, futur créateur de packs et éventuel service de catalogue.

## Forces de décision

- sécurité ;
- déterminisme ;
- lisibilité et outillage éditorial ;
- compatibilité entre versions ;
- fonctionnement hors ligne ;
- possibilité de valider avant installation ;
- indépendance du framework client.

## Options examinées

### Extensions exécutables

Très flexibles, mais incompatibles avec la sécurité, la portabilité, l’examen des boutiques et le déterminisme. Rejetées.

### Format binaire propriétaire

Compact et potentiellement rapide, mais difficile à inspecter, produire et faire évoluer au début. Non retenu pour la première version.

### JSON déclaratif avec médias

Lisible, largement supporté, validable par schéma et suffisant pour les volumes du MVP. Retenu.

### Contenu distant interprété à la volée

Permet une mise à jour rapide mais rend le réseau obligatoire et affaiblit la reproductibilité. Rejeté pour le chemin de jeu.

## Décision

Le pack initial est une archive contrôlée contenant :

- un manifeste JSON ;
- des documents JSON conformes à un schéma versionné ;
- des ressources médias dans des formats autorisés ;
- un inventaire d’intégrité ;
- aucune ressource exécutable.

Le format sépare version du contrat et version éditoriale du pack. Une capacité structurelle inconnue est traitée selon sa déclaration obligatoire ou facultative ; un champ obligatoire incompris bloque l’activation.

## Règles associées

- encodage texte unique et normalisé ;
- identifiants opaques et stables ;
- chemins relatifs confinés à l’archive ;
- limites de profondeur, taille, nombre de fichiers et expansion ;
- médias explicitement typés ;
- références vérifiées avant activation ;
- texte rendu comme contenu sûr ;
- installation atomique ;
- schéma formel distribué avec les outils d’auteur.

## Conséquences positives

- inspection et diagnostic simples ;
- génération par différents outils ;
- validation hors application ;
- reproductibilité d’une version ;
- distribution hors ligne ;
- compatibilité avec signatures et catalogues futurs.

## Coûts et conséquences négatives

- taille supérieure à un format binaire ;
- discipline stricte requise sur nombres et valeurs ;
- besoin d’indexation locale pour une consultation efficace ;
- aucune extension arbitraire par l’auteur ;
- évolutions du contrat à gouverner.

## Risques

### Contrat trop extensible

Des champs génériques ou expressions pourraient reconstituer un langage de programmation. Les opérations sont donc énumérées et implémentées par le moteur.

### Contrat trop figé

Les auteurs pourraient être bloqués. Les capacités versionnées et blocs documentaires génériques offrent une extension contrôlée.

### Archive hostile

Décompression excessive, traversée de chemin ou média malformé. Le pipeline isole, limite et valide avant activation.

## Validation de la décision

- deux packs pilotes produits sans modification du chargeur ;
- pack invalide refusé avec diagnostic précis ;
- mise à jour mineure et majeure simulée ;
- validation indépendante du client ;
- mesure confirmant que l’indexation répond aux objectifs sur appareils de référence.

## Conditions de réexamen

Un format binaire ou une base précompilée peut être ajouté comme représentation optimisée si les mesures démontrent un besoin. Le modèle déclaratif et le schéma restent alors la source d’autorité, et le moteur ne reçoit toujours aucun code.

## Documents liés

- [PACK_SYSTEM.md](../PACK_SYSTEM.md)
- [CARD_MODEL.md](../CARD_MODEL.md)
- [0001-data-driven-pack-boundary.md](0001-data-driven-pack-boundary.md)
- [0006-stable-identities-and-content-migrations.md](0006-stable-identities-and-content-migrations.md)
