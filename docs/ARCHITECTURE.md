# Architecture de référence

## Statut

- Statut : validé le 2026-08-03
- Portée : architecture logique du client MVP et frontières préparant les évolutions
- Style : application locale modulaire, pilotée par données, sans backend MVP
- Contrainte absolue : aucune implémentation avant validation de la documentation

## Objectifs architecturaux

L’architecture doit garantir que :

- un nouveau thème s’ajoute par un pack, sans changement du moteur ;
- le gameplay fonctionne entièrement hors ligne ;
- la logique de déduction reste déterministe et testable sans interface ;
- les données documentaires ne peuvent pas influencer une partie ;
- la progression locale est cohérente malgré interruptions et mises à jour ;
- le mode local protège les secrets par ses transitions d’état ;
- les choix du MVP n’imposent pas un backend ou une communauté prématurés ;
- les futurs services en ligne puissent se brancher autour du contrat de pack sans refonte du domaine.

## Contraintes de contexte

- téléphone comme support principal ;
- Android visé en priorité sur téléphone et tablette portrait ; iOS préparé pour une phase future ;
- fonctionnement hors ligne avec packs installés ;
- aucun compte, paiement, publicité ou réseau requis ;
- appareil partagé dans le mode local ;
- contenu potentiellement riche en médias ;
- futur contenu communautaire potentiellement non fiable ;
- modèle et format de pack encore sous contrôle de version.

## Style architectural

### Monolithe modulaire local

Le MVP est une seule application distribuable, structurée en modules fortement délimités. Il n’utilise ni microservices, ni moteur de jeu externe, ni bus distribué.

Ce choix réduit la complexité opérationnelle tout en conservant des frontières suffisamment nettes pour extraire plus tard les fonctions réellement distantes : catalogue communautaire, identité, publication, modération et parties en ligne.

### Domaine au centre

Les règles de gameplay, progression et compatibilité ne dépendent pas du framework d’interface, de la base locale ou du système de fichiers. Les détails de plateforme implémentent des contrats définis par le domaine ou la couche applicative.

### Pilotage par données

Le moteur reçoit une projection validée et immuable d’un pack. Il ne connaît aucun identifiant thématique et ne comporte aucune condition sur un nom de collection, de carte ou d’attribut.

### Local-first

Les opérations du MVP prennent leur décision à partir des données présentes sur l’appareil. Aucune action principale n’attend un serveur. Les futurs synchronisation et catalogue seront des capacités additionnelles, non des dépendances du moteur.

## Couches logiques

### Présentation

Responsabilités :

- rendre les écrans et états accessibles ;
- collecter les intentions du joueur ;
- orchestrer les animations sans décider des règles ;
- masquer les informations privées du multijoueur ;
- formater textes et nombres localisés fournis par les services appropriés.

La présentation ne calcule pas une réponse, n’incrémente pas une progression et ne lit pas directement les fichiers de pack.

### Application

Responsabilités :

- exécuter les cas d’usage ;
- ouvrir, suspendre, reprendre et terminer une partie ;
- coordonner transaction de victoire et découverte ;
- demander l’installation ou la validation d’un pack ;
- produire des modèles de lecture pour l’interface ;
- appliquer les autorisations de consultation d’une fiche.

Cette couche gère la séquence, pas les détails d’affichage ou de stockage.

### Domaine

Responsabilités :

- invariants d’une partie ;
- calcul déterministe des réponses ;
- réduction des candidates ;
- règles de proposition et de résolution ;
- état des tours du mode local ;
- identité et version de contenu ;
- règle de découverte idempotente ;
- calcul conceptuel de progression ;
- compatibilité et migrations déclaratives.

Le domaine ne dépend d’aucun SDK de plateforme.

### Infrastructure

Responsabilités :

- base de données locale ;
- fichiers et médias ;
- installation atomique des packs ;
- vérification d’intégrité ;
- adaptation aux sauvegardes et au cycle de vie du système ;
- génération de miniatures et caches ;
- journal de diagnostic local ;
- futurs adaptateurs réseau, absents du chemin critique MVP.

## Modules

### Catalogue de packs

Maintient la liste des versions installées, leur statut et les collections exposées. Il répond à « quelles collections sont disponibles ? » sans exposer les détails du système de fichiers.

### Validation de packs

Valide structure, références, compatibilité, gameplay, médias et sécurité. Il produit des diagnostics structurés. Le validateur est réutilisable par l’application, les tests éditoriaux et le futur outil de création.

### Installation de packs

Coordonne l’espace temporaire, l’intégrité, la validation, les migrations, le remplacement atomique et l’indexation. Il n’active une version qu’après succès complet.

### Projection de contenu

Transforme un pack validé en vues immuables et limitées :

- projection gameplay pour le moteur ;
- projection découverte pour les fiches ;
- projection catalogue pour les listes ;
- projection de localisation pour les libellés.

Cette séparation empêche un accès accidentel du moteur à la fiche.

### Moteur de déduction

Module pur et indépendant du mode. Il :

- reçoit le plateau, le secret et les questions validées ;
- évalue une question ;
- réduit les candidates ;
- vérifie une proposition ;
- garantit les invariants ;
- produit un nouvel état et des faits de domaine.

Il ne choisit pas d’écran, n’enregistre pas de fichier et ne débloque pas de carte.

### Orchestration Solo

Compose un plateau, choisit le secret, appelle le moteur, sauvegarde l’état et coordonne le résultat avec le système de découverte.

### Orchestration Deux Joueurs Local

Maintient deux secrets, deux états de déduction, le joueur attendu et les écrans de confidentialité. Il appelle le même moteur de déduction que le solo.

### Découverte

Applique une identification correcte à une progression locale de manière idempotente. Il ne lit pas les détails documentaires et ne décide pas du rendu de la célébration.

### Collection personnelle

Construit les compteurs et les grilles à partir du catalogue de contenu et des identités découvertes. Il traite les cartes actives, archivées, orphelines et migrées.

### Consultation documentaire

Vérifie l’autorisation de déblocage, charge la projection découverte et adapte les blocs autorisés. Une demande concernant une carte inconnue échoue explicitement sans renvoyer la fiche.

### Médias

Résout une référence validée vers une ressource locale, sélectionne une variante adaptée, fournit les métadonnées d’accessibilité et gère les caches reconstructibles.

### Localisation

Résout les ressources de l’application et celles du pack selon la langue et le repli. Il ne modifie pas les identifiants ni les valeurs de gameplay.

### Réglages et confidentialité

Conserve préférences de son, mouvement, aide et diagnostics. Il coordonne le masquage de l’application en arrière-plan, surtout en mode local.

## Règles de dépendance

1. La présentation dépend des cas d’usage, jamais des adaptateurs de stockage concrets.
2. L’application dépend du domaine et de contrats d’infrastructure.
3. Le domaine ne dépend que de types fondamentaux et de ses propres abstractions.
4. L’infrastructure dépend des contrats à implémenter, pas l’inverse.
5. Le moteur de déduction ne dépend pas de la découverte ou des fiches.
6. La collection personnelle ne modifie jamais les données du pack.
7. Le validateur de pack ne dépend pas d’un thème concret.
8. Les modules futurs en ligne n’entrent pas dans le chemin de décision d’une partie hors ligne.

Ces règles doivent être vérifiées par l’organisation des modules, la revue et des tests d’architecture lorsque l’écosystème le permet.

## Agrégats et cohérence

### Partie Solo

Frontière de cohérence contenant : identité de partie, version figée, plateau, secret, historique, candidates, tentatives restantes, état et résultat.

Toute question transforme cet agrégat en un nouvel état cohérent. Une sauvegarde partielle d’une réponse sans élimination est interdite.

### Partie Locale

Frontière contenant : deux secrets, deux états de déduction manuels, tentatives par joueur, joueur attendu, phase de confidentialité et résultat. Le mode local reste en mémoire pendant la session mais n’est pas repris après une interruption durable.

### Progression de collection

Frontière logique contenant les identités découvertes et migrations appliquées pour une collection. Le compteur est une projection calculée avec la version active, pas une valeur modifiée indépendamment.

### Installation de pack

Frontière opérationnelle contenant version précédente, version candidate, diagnostics et plan de migration. L’activation est tout ou rien.

## Cas d’usage principaux

### Lancer une partie Solo

1. demander une collection au catalogue ;
2. obtenir une projection gameplay validée ;
3. composer un plateau ;
4. choisir un secret ;
5. créer l’état de partie ;
6. persister ;
7. exposer le modèle d’écran.

Si une étape échoue, aucune partie active incomplète n’est présentée.

### Poser une question

1. vérifier que la partie attend une question ;
2. résoudre l’identité de question dans la version figée ;
3. demander l’évaluation au moteur ;
4. obtenir réponse et nouvel ensemble ;
5. persister l’état complet ;
6. notifier la présentation pour l’animation.

L’animation n’est jamais la source de l’état.

### Terminer sur une victoire

1. vérifier la proposition dans le moteur ;
2. inscrire le résultat ;
3. émettre le fait « identification correcte » dans la même transaction locale logique ;
4. appliquer idempotemment la découverte ;
5. mettre à jour la projection ;
6. rendre disponible l’écran victoire/nouvelle découverte.

Si l’application s’interrompt après la transaction, l’écran se reconstruit depuis l’état enregistré.

### Ouvrir une fiche

1. demander l’identité de carte ;
2. vérifier la progression ;
3. résoudre la version active et la migration ;
4. charger la projection découverte ;
5. résoudre les médias et la langue ;
6. rendre le modèle de lecture.

Le contrôle de déblocage se fait avant le chargement du contenu détaillé.

### Installer une mise à jour

1. charger en zone isolée ;
2. vérifier compatibilité et intégrité ;
3. valider ;
4. analyser parties actives et progression ;
5. préparer une migration ;
6. installer et indexer ;
7. activer atomiquement ;
8. conserver ou nettoyer la version précédente lorsque plus aucune partie ne la référence.

## Événements de domaine locaux

Les événements servent à découpler les réactions internes, sans introduire de bus distribué.

Événements conceptuels utiles :

- partie créée ;
- question répondue ;
- proposition correcte ;
- proposition incorrecte ;
- tentative consommée ;
- partie abandonnée ;
- carte découverte ;
- collection complétée ;
- pack installé ;
- pack mis à jour ;
- carte migrée ;
- pack désactivé.

Ils sont enregistrés ou traités dans les frontières transactionnelles nécessaires. Un événement n’est pas une autorisation d’envoyer des données en ligne.

## Stockage

### Deux catégories

#### Contenu versionné

Packs, définitions, textes et médias sont des données installées, remplaçables et validées. Le pack reste la source de vérité.

#### Données utilisateur locales

Progression, parties actives, résultats nécessaires, migrations et préférences sont persistants et ne doivent pas être écrasés lors d’une mise à jour de contenu.

Séparer ces catégories réduit le risque qu’une désinstallation de ressource efface les découvertes.

### Base locale

Une base transactionnelle embarquée est recommandée pour :

- identités de packs installés ;
- progression et migrations ;
- parties sauvegardées ;
- index de consultation ;
- préférences structurées lorsque pertinent.

Les gros médias restent dans un stockage de fichiers contrôlé. La base référence leur identité logique et leur emplacement validé.

### Transactions

Transactions obligatoires :

- réponse et élimination ;
- proposition incorrecte, décrément de tentative et élimination de la carte proposée ;
- résolution et découverte ;
- migration de progression ;
- activation d’une version de pack ;
- réinitialisation ciblée.

## Compatibilité des parties avec les packs

Une partie conserve la version exacte de pack. Deux stratégies compatibles sont possibles :

- conserver localement la version tant qu’une partie la référence ;
- stocker dans la partie un instantané minimal immuable du gameplay nécessaire.

La décision de référence privilégie la conservation de version pour le MVP, car elle réduit la duplication et permet de vérifier l’intégrité. Un nettoyage retire l’ancienne version seulement après fin ou abandon de toutes les parties liées.

Une fiche après victoire utilise la version active lorsque l’identité migre sans ambiguïté ; sinon, elle signale la transition plutôt que de présenter un contenu erroné.

## Gestion des erreurs

### Erreurs attendues

- pack incompatible ;
- référence média manquante ;
- partie liée à une version retirée ;
- migration ambiguë ;
- stockage plein ;
- donnée locale corrompue ;
- absence d’autorisation pour une fiche.

Chaque erreur possède : catégorie, contexte non sensible, action récupérable éventuelle et niveau de diagnostic. L’interface traduit cette structure en langage joueur.

### Principes de récupération

- ne jamais inventer une réponse ou une découverte ;
- préserver la dernière version valide d’un pack ;
- préserver la progression avant les caches ;
- isoler la collection défectueuse plutôt que bloquer toute l’application ;
- proposer une réinitialisation ciblée avant une réinitialisation globale ;
- conserver un diagnostic local exportable seulement sur action explicite.

## Sécurité

### Packs

- données uniquement ;
- aucun code ou script ;
- validation avant activation ;
- décompression et chemins confinés ;
- quotas de taille et nombre ;
- formats médias autorisés ;
- rendu de texte sûr ;
- liens externes confirmés ;
- certification et signature obligatoires pour toute distribution MVP.

### Secrets locaux

Les cartes secrètes doivent être masquées de la présentation, des aperçus système et des journaux. Le stockage n’a pas à résister à un propriétaire d’appareil hostile, mais les secrets peuvent être protégés avec les capacités standards du stockage applicatif afin d’éviter une exposition triviale.

### Données personnelles

Le MVP n’en collecte pas. Les noms temporaires du mode local restent attachés à la partie et ne deviennent pas des profils.

## Performance

Objectifs à mesurer sur un appareil de référence défini au début du développement :

- affichage de l’accueil utilisable sans attendre le décodage de tous les médias ;
- ouverture d’une collection perceptuellement immédiate après indexation ;
- réponse logique à une question calculée en moins d’une trame perceptible pour un plateau MVP ;
- animation fluide même avec 24 cartes ;
- mémoire bornée par chargement paresseux des médias ;
- installation n’immobilisant pas l’interface ;
- démarrage hors ligne sans tentative réseau bloquante.

Les seuils chiffrés précis seront attachés aux appareils cibles dans la phase de fondation, car les fixer sans prototype ou matériel de référence créerait une fausse précision.

## Observabilité et diagnostics

Le MVP utilise des journaux locaux structurés et minimisés :

- cycle de validation d’un pack ;
- migration ;
- transitions invalides ;
- erreurs de média ;
- récupération de transaction.

Ils ne contiennent pas de fiche complète, secret en clair si évitable, nom de joueur ou historique comportemental détaillé. Aucun service d’analytique tiers ni aucune transmission de données de jeu n’est autorisé au MVP.

Un export de diagnostic demande une action explicite, affiche ce qui sera partagé et reste hors flux de jeu.

## Stratégie de tests

### Domaine

- réponses pour chaque famille d’attribut ;
- élimination cumulée ;
- invariants et transitions impossibles ;
- propositions ;
- alternance locale ;
- idempotence de découverte ;
- calcul de progression et migrations.

### Contrat de packs

- packs minimaux valides ;
- références manquantes ;
- valeurs inconnues ;
- paires indistinguables ;
- langues partielles ;
- médias invalides ;
- versions futures ;
- migrations de fusion, scission et retrait.

### Persistance

- interruption après chaque étape transactionnelle ;
- reprise exacte ;
- mise à jour avec partie active ;
- stockage plein ;
- corruption ciblée ;
- désinstallation/réinstallation.

### Interface

- parcours critiques de bout en bout ;
- secret jamais exposé ;
- accessibilité ;
- texte agrandi et traductions longues ;
- réduction des mouvements ;
- erreurs et états vides.

### Architecture

- aucun import de contenu thématique dans le moteur ;
- aucune dépendance du domaine vers l’interface ou la base ;
- aucune projection découverte accessible au moteur ;
- aucune dépendance réseau dans les cas d’usage hors ligne.

## Évolution vers les fonctions futures

### Catalogue et communauté

Un service distant distribuera les mêmes packs déclaratifs. L’application ajoutera authentification de provenance, téléchargement, modération et cache, sans changer le moteur.

### Créateur de packs

Un outil séparé ou un module futur produira le contrat standard et réutilisera le validateur. Il ne génèrera pas du code applicatif.

### Compte et synchronisation

La progression locale pourra être associée à un compte et synchronisée via des opérations idempotentes sur les identités stables. Les règles de conflit seront spécifiées à ce moment ; aucune table distante n’est créée au MVP.

### Jeu en ligne

Le moteur déterministe peut être exécuté côté autorité de partie. Le transport, l’anti-triche, la présence et le matchmaking formeront des modules distincts. Le mode local ne sera pas réutilisé comme protocole réseau improvisé.

### Classements et défis

Ils consommeront des résultats validés par leur mode sans modifier la règle de déduction. Ils restent hors modèle MVP afin d’éviter un score prématuré.

## Risques architecturaux et réponses

| Risque | Réponse |
|---|---|
| Le format devient trop spécifique au premier pack | Créer au moins deux packs pilotes de thèmes différents et des tests de contrat. |
| Les attributs génériques deviennent un langage de programmation | Limiter familles et opérations déclaratives ; refuser scripts et expressions arbitraires. |
| Une mise à jour casse les découvertes | Identités stables, migration explicite, activation atomique. |
| Les médias saturent mémoire et stockage | Quotas, variantes, chargement paresseux, caches reconstructibles. |
| La présentation contourne un déblocage | Autorisation dans le cas d’usage avant chargement de la projection découverte. |
| Le multijoueur révèle un secret | Machine à états, écrans neutres, masquage en arrière-plan, tests bout en bout. |
| La préparation du futur surcomplexifie le MVP | Frontières et contrats maintenant ; services distants seulement lorsqu’ils sont requis. |

## Critères d’acceptation architecturaux

- Deux packs pilotes sans domaine commun s’exécutent avec le même moteur.
- Le moteur se teste sans framework d’interface, réseau, base ou médias documentaires.
- Une partie et une découverte sont récupérables après interruption à chaque frontière transactionnelle.
- Une mise à jour incompatible n’écrase jamais la dernière version valide.
- Le domaine ne contient aucun nom de collection ou attribut de contenu.
- La consultation d’une fiche inconnue est refusée par la couche applicative.
- Une panne d’un pack n’empêche pas d’utiliser les autres.
- Les futures capacités réseau peuvent se brancher autour des ports existants sans devenir requises hors ligne.

## Documents associés

- [TECH_DECISIONS.md](TECH_DECISIONS.md)
- [PACK_SYSTEM.md](PACK_SYSTEM.md)
- [CARD_MODEL.md](CARD_MODEL.md)
- [ROADMAP.md](ROADMAP.md)
- [DECISIONS/README.md](DECISIONS/README.md)
