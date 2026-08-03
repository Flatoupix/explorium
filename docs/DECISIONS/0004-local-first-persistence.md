# ADR-0004 — Persistance locale sans backend pour le MVP

- Statut : Accepté
- Date : 2026-08-01
- Décideurs : produit, architecture et confidentialité Explorium

## Contexte

Le MVP exclut comptes, mode en ligne et communauté. Ses parcours — jeu, reprise, découverte et consultation — peuvent fonctionner entièrement avec les packs installés sur l’appareil.

Construire un backend dès maintenant créerait des décisions d’identité, de sécurité, d’exploitation et de synchronisation sans besoin utilisateur validé.

## Forces de décision

- simplicité du MVP ;
- absence de compte ;
- jeu hors ligne ;
- respect de la vie privée ;
- reprise robuste ;
- évolution future sans dette irréversible.

## Options examinées

### Backend comme source de vérité

Facilite la synchronisation future, mais impose compte ou identité anonyme, réseau, exploitation et règles de conflit. Rejeté.

### Stockage simple de préférences

Facile à démarrer, mais insuffisant pour transactions, migrations, parties complexes et progression fiable. Rejeté comme stockage principal.

### Base transactionnelle locale et fichiers versionnés

Répond au besoin réel, permet fonctionnement hors ligne et prépare des opérations de synchronisation futures. Retenu.

## Décision

Le MVP conserve localement :

- parties actives et résultats nécessaires ;
- identités de découvertes ;
- migrations appliquées ;
- catalogue des packs installés ;
- préférences et diagnostics minimisés.

SQLite est la base structurée proposée. Les médias et versions de packs utilisent des fichiers contrôlés. Aucun backend Explorium n’est requis ou appelé pour les parcours principaux.

La progression appartient à l’installation. Les noms temporaires du mode local ne créent pas de profils.

## Frontières transactionnelles

- réponse et nouvel ensemble de candidates ;
- résultat et découverte ;
- activation d’un pack et migration ;
- réinitialisation ciblée ;
- transition de tour du mode local.

Une animation ou un écran n’est jamais la source de vérité d’une transaction.

## Conséquences positives

- jeu complet sans réseau ;
- moins de collecte de données ;
- modes de panne réduits ;
- développement et exploitation simplifiés ;
- transactions et reprise maîtrisables ;
- aucun compte obligatoire créé prématurément.

## Coûts et conséquences négatives

- pas de synchronisation multi-appareils ;
- restauration dépendante des sauvegardes système ;
- bibliothèque partagée entre personnes utilisant l’installation ;
- risque de perte si l’appareil et sa sauvegarde sont perdus ;
- future migration vers un compte à spécifier.

## Préparation du futur

- identités globalement stables ;
- opérations de découverte idempotentes ;
- dates non considérées comme autorité absolue ;
- séparation entre contenu et progression ;
- dépôts abstraits derrière les cas d’usage ;
- aucune hypothèse que « local » signifie définitivement « unique » dans le modèle d’identité.

Ces préparations n’incluent ni table serveur, ni protocole de synchronisation.

## Vie privée

- pas de SDK analytique tiers ;
- pas d’identité publicitaire ;
- diagnostics locaux minimisés ;
- export seulement sur action ;
- politique claire sur les sauvegardes OS ;
- suppression ciblée et globale possible avec confirmation.

## Tests de validation

- fermeture après chaque étape d’une victoire ;
- réponse restaurée sans double élimination ;
- découverte traitée deux fois sans doublon ;
- désinstallation et réinstallation d’un pack ;
- migration avec stockage presque plein ;
- corruption isolée sans perte des autres collections ;
- absence de trafic réseau dans les parcours MVP.

## Conditions de réexamen

La décision sera complétée lorsqu’un compte, une synchronisation ou un mode en ligne sera spécifié. Le fonctionnement local hors ligne des packs installés restera une exigence, sauf décision produit majeure explicitement validée.

## Documents liés

- [ARCHITECTURE.md](../ARCHITECTURE.md)
- [COLLECTION_SYSTEM.md](../COLLECTION_SYSTEM.md)
- [DISCOVERY_SYSTEM.md](../DISCOVERY_SYSTEM.md)
- [0006-stable-identities-and-content-migrations.md](0006-stable-identities-and-content-migrations.md)
