# Système de packs

## Objectif

Le pack est l’unité autonome qui transforme le moteur universel d’Explorium en une collection jouable et consultable. Ajouter, mettre à jour ou retirer une collection ne doit nécessiter aucune modification du code du moteur.

Ce document décrit le contrat fonctionnel du pack. Le format sérialisé exact et son schéma formel seront produits après validation de cette documentation, pendant la phase de développement.

## Principes obligatoires

1. Le moteur ne contient aucune connaissance thématique.
2. Un pack déclare tout ce qui est nécessaire à sa collection : identité, cartes, attributs, questions, textes, médias et compatibilité.
3. La partie gameplay et la partie découverte restent séparées, même lorsqu’elles décrivent la même carte.
4. Un pack est versionné, identifiable, validable et installable comme une unité.
5. Une erreur de contenu n’est jamais compensée par une règle spéciale dans le moteur.
6. Un pack non fiable est traité comme de la donnée, jamais comme du code exécutable.
7. Les versions futures du contrat doivent pouvoir évoluer sans rendre silencieusement la progression incohérente.

## Périmètre du MVP

Le MVP sait :

- charger un ou plusieurs packs fournis avec l’application ou installés par un mécanisme de développement contrôlé ;
- valider leur compatibilité et leur intégrité ;
- afficher les collections valides ;
- jouer hors ligne avec leurs données locales ;
- consulter les fiches débloquées ;
- mettre à jour un pack en préservant la progression lorsque la migration est sûre ;
- désactiver proprement un pack invalide.

Le MVP accepte uniquement des packs officiels certifiés par Explorium. Un pack non certifié, modifié ou signé par une autorité inconnue est refusé avant installation.

Le MVP ne sait pas :

- créer un pack dans l’application ;
- télécharger depuis une communauté ;
- publier, noter ou commenter ;
- exécuter des extensions ou scripts fournis par un auteur ;
- gérer des achats ou droits d’accès distants.

## Anatomie conceptuelle

Un pack contient les ensembles logiques suivants.

### Manifeste

Le manifeste identifie et décrit l’unité installable :

- identifiant global stable du pack ;
- version du pack ;
- version minimale et maximale du contrat acceptées ;
- nom, résumé et visuels de présentation localisés ;
- auteur ou éditeur ;
- licence du contenu et informations d’attribution ;
- langues incluses et langue de repli ;
- date éditoriale de publication ou mise à jour ;
- collections incluses ;
- empreinte d’intégrité ;
- capacités utilisées par le pack ;
- éventuelles instructions de migration d’identifiants sous forme déclarative.

Le manifeste ne contient aucune instruction exécutable.

### Définition de collection

Une collection déclare :

- son identifiant stable dans le pack ;
- son titre et sa présentation ;
- ses visuels ;
- l’ordre éditorial de ses cartes et questions ;
- ses tailles de plateau autorisées ;
- les noms localisés, toujours affichés en partie dans le MVP ;
- ses définitions d’attributs et de questions ;
- la liste de ses cartes ;
- ses réglages de présentation autorisés par le moteur.

Un pack peut techniquement contenir plusieurs collections, afin de permettre plus tard des ensembles éditoriaux cohérents. Pour le MVP, la recommandation est une collection principale par pack : version, progression et installation restent plus simples à comprendre.

### Dictionnaire d’attributs

Le dictionnaire définit le vocabulaire de gameplay du pack :

- identifiant de l’attribut ;
- famille de valeur ;
- valeurs autorisées ou bornes ;
- complétude requise ;
- ordre éventuel ;
- formulations de questions associées ;
- libellés localisés ;
- ordre et catégorie d’affichage.

Les attributs n’ont pas de signification universelle dans le moteur. « vole » et « porte un chapeau » sont deux identifiants opaques soumis aux mêmes opérations génériques.

### Cartes

Chaque carte relie :

- une identité stable ;
- un enregistrement gameplay ;
- un enregistrement découverte ;
- des références vers des médias internes au pack ;
- un état éditorial actif ou retiré ;
- des alias d’identifiants en cas de migration explicitement déclarée.

Le modèle détaillé se trouve dans [CARD_MODEL.md](CARD_MODEL.md).

### Ressources localisées

Les textes ne doivent pas être dupliqués dans la logique. Le pack fournit des valeurs par langue pour :

- titres et résumés ;
- noms de cartes ;
- descriptions, caractéristiques et anecdotes ;
- questions et valeurs affichées ;
- crédits et attributions.

La langue de repli est obligatoire. Une traduction partielle est autorisée seulement si le repli est clairement déclaré et que l’interface peut indiquer la langue réellement affichée.

### Médias

Les médias peuvent inclure :

- image de couverture de collection ;
- miniature et image principale de carte ;
- galerie documentaire ;
- sons documentaires ;
- pictogrammes éditoriaux ;
- informations d’auteur, source, licence, texte alternatif et focalisation de recadrage.

Une référence média comporte une identité logique et des métadonnées. Le moteur choisit la ressource adaptée à l’affichage sans déduire son usage depuis le nom du fichier.

## Identifiants

### Exigences

Les identifiants de pack, collection, carte, attribut, question et média sont :

- uniques dans leur espace défini ;
- stables entre versions ;
- indépendants du texte localisé ;
- insensibles au changement de nom éditorial ;
- jamais recyclés pour désigner un autre concept ;
- comparés comme des valeurs opaques.

L’identité persistante d’une carte combine l’autorité du pack, la collection et l’identifiant de carte. Cela évite une collision entre deux auteurs utilisant chacun « aigle ».

### Retrait et remplacement

Une carte retirée conserve son identifiant dans l’historique. Elle ne doit pas être remplacée par une nouvelle carte sous le même identifiant.

Si deux cartes fusionnent ou si une identité doit réellement changer, le pack publie une table de migration déclarative. Toute migration ambiguë est refusée et demande une décision éditoriale.

## Versionnage

### Version du contrat

La version du contrat décrit les capacités structurelles comprises par le moteur. Une évolution incompatible augmente la version majeure du contrat. Le moteur :

- charge les versions qu’il déclare supporter ;
- refuse une version future inconnue ;
- ne tente pas de deviner un champ obligatoire ;
- signale clairement l’incompatibilité.

### Version du pack

La version du pack suit trois niveaux de changement :

- majeur : changement éditorial ou identitaire nécessitant une migration ou pouvant affecter la jouabilité ;
- mineur : ajout compatible de cartes, traductions, questions ou médias ;
- correctif : correction compatible de texte, média ou donnée sans changement intentionnel d’identité.

La version exacte est figée dans toute partie active. Une mise à jour n’altère jamais une partie en cours.

### Compatibilité de progression

Une mise à jour est compatible si chaque carte découverte peut être reliée sans ambiguïté à la même carte ou à une migration explicitement déclarée.

Lors d’un ajout de cartes :

- le nombre découvert reste identique ;
- le total augmente ;
- le pourcentage peut baisser sans perte de découverte ;
- l’interface peut indiquer que la collection s’est enrichie.

Lors d’un retrait :

- la découverte historique reste conservée dans les données locales ;
- la carte ne compte plus dans le total jouable courant ;
- si sa fiche reste disponible dans les ressources installées, elle peut apparaître comme archivée ;
- aucune autre carte n’hérite automatiquement de son état.

## Installation

### Étapes logiques

1. Réception du paquet dans un espace temporaire isolé.
2. Vérification de la taille, de l’intégrité et du type des ressources.
3. Lecture du manifeste.
4. Vérification de la compatibilité du contrat.
5. Validation structurelle de toutes les références.
6. Validation de jouabilité et de contenu minimum.
7. Calcul du plan de migration si une version existe déjà.
8. Installation atomique de la nouvelle version.
9. Indexation locale des collections et cartes.
10. Activation seulement après succès complet.

Un échec laisse la version précédente intacte et fournit un diagnostic exploitable. Un pack partiellement copié n’est jamais visible au joueur.

### Sources dans le MVP

Les packs officiels sont intégrés à l’application ou distribués par un canal Explorium contrôlé. Leur manifeste et leur empreinte sont certifiés. La présence d’un mécanisme interne d’import ne signifie pas qu’un navigateur communautaire existe.

Les futures sources — catalogue officiel, fichier local, lien de partage, communauté — alimenteront le même pipeline de validation.

### Certification

La certification vérifiable lie l’autorité, l’identité stable, la version, l’intégrité, la compatibilité et la provenance. La validation technique ne suffit pas : un pack structurellement valide mais non certifié reste inutilisable dans le MVP.

Les builds de développement peuvent employer une autorité de test distincte. Ils ne doivent jamais produire un artefact confondu avec une certification de production.

## Validation

### Validation structurelle

- manifeste et champs obligatoires présents ;
- identifiants uniques et références résolues ;
- types et valeurs conformes ;
- langues de repli complètes ;
- médias requis présents ;
- chemins confinés à l’espace du pack ;
- tailles et formats acceptables ;
- absence de contenu exécutable.

### Validation de gameplay

- minimum de cartes éligibles atteint ;
- tailles de plateau réalistes ;
- attributs de question renseignés pour toutes les cartes concernées ;
- réponses binaires déterminables ;
- chaque paire de cartes potentiellement réunie peut être distinguée ;
- aucune question ne cible une donnée documentaire ;
- aucune question n’est constamment vraie ou fausse sur toute la collection sans justification éditoriale ;
- valeurs numériques et ordres cohérents.

### Validation de découverte

- nom et visuel principal présents ;
- description minimale présente dans la langue de repli ;
- crédits et licences renseignés pour les médias ;
- liens externes identifiés comme tels ;
- texte alternatif présent lorsque requis ;
- galerie et son facultatifs, mais valides s’ils existent.

### Niveaux de diagnostic

| Niveau | Effet |
|---|---|
| Bloquant | Le pack ou la collection n’est pas activé. |
| Avertissement | Le pack reste jouable, mais sa qualité ou son équilibre mérite révision. |
| Information | Suggestion éditoriale sans impact sur la validité. |

Le moteur d’exécution ne corrige pas le contenu. Les outils d’auteur futurs pourront guider la correction à partir des mêmes diagnostics.

## Sécurité et confiance

Même hors communauté, le contrat est conçu pour des packs potentiellement non fiables :

- aucun script, extension native ou formule dynamique ;
- chemins de fichiers relatifs et confinés ;
- limites sur la taille totale, le nombre de fichiers et la décompression ;
- formats médias autorisés explicitement ;
- texte rendu sans interprétation de balisage dangereux ;
- liens externes ouverts seulement après action et information du joueur ;
- signatures éditoriales possibles pour les packs officiels ;
- installation et indexation atomiques ;
- possibilité de désactiver un pack sans supprimer la progression.

La modération éditoriale et les règles de communauté restent hors MVP, mais la provenance et la licence sont conservées dès maintenant.

## Localisation

Le moteur ne concatène pas des fragments de phrases pour construire une question. Le pack fournit une formulation complète par question et par langue, ce qui permet l’accord grammatical et la qualité éditoriale.

Les valeurs affichées ont leurs propres libellés localisés, distincts des identifiants. Une correction de traduction ne change donc ni la réponse ni la progression.

Si la langue de l’interface n’est pas disponible :

1. utiliser la langue de repli du pack ;
2. indiquer cette langue dans le détail de la collection ;
3. ne jamais traduire automatiquement pendant une partie MVP.

## Performance et fonctionnement hors ligne

Après installation, une collection doit être entièrement jouable et ses fiches entièrement consultables sans réseau, à l’exception de liens externes explicitement signalés.

Le système peut générer des index locaux et miniatures dérivées. Ces dérivés :

- ne modifient pas le pack source ;
- peuvent être reconstruits ;
- sont invalidés lorsque la version concernée change ;
- ne deviennent jamais l’unique source d’une donnée de progression.

Le chargement initial doit éviter de décoder tous les médias en mémoire. Les limites chiffrées seront fixées après prototype sur les appareils cibles.

## Cycle de vie

### Actif

Le pack est compatible, validé, certifié et visible.

### Désactivé

Le pack reste installé mais n’apparaît pas dans le parcours principal. Sa progression est conservée.

### Incompatible

Le pack ne peut pas être utilisé avec cette version du moteur. Un diagnostic et l’action possible sont présentés.

### Mise à jour en attente

Une partie active ou une migration non validée empêche l’activation immédiate de la nouvelle version.

### Désinstallé

Les ressources sont retirées. La progression est conservée par défaut afin qu’une réinstallation la restaure. Une suppression définitive de progression demande une action séparée et explicite.

## Contrat avec les autres sous-systèmes

- Le gameplay reçoit une vue immuable des cartes, attributs et questions d’une version.
- La découverte reçoit uniquement les fiches des cartes autorisées par la progression.
- La collection reçoit les identités, états éditoriaux et totaux, jamais les détails de calcul des questions.
- L’interface reçoit des modèles localisés déjà validés.
- La persistance conserve les références d’identité et de version, pas une copie incontrôlée de tout le contenu.

## Critères d’acceptation

- Un pack de thème inédit peut être ajouté sans modification du moteur.
- Un pack invalide n’endommage ni un pack actif ni la progression.
- Un pack non certifié ou dont l’intégrité a changé est refusé.
- Deux packs peuvent employer le même identifiant local de carte sans collision globale.
- Une partie active reste liée à sa version de contenu.
- Une traduction ou un renommage ne supprime aucune découverte.
- Une mise à jour ajoutant des cartes recalcule le total sans perdre les cartes connues.
- Une désinstallation conserve la progression par défaut.
- Une réinstallation ne restaure la progression que pour la même identité certifiée ou une migration certifiée.
- Aucune ressource du pack n’est exécutée comme du code.
- Tous les usages de fichiers et de liens restent confinés et validés.

## Évolution vers la communauté

Le futur catalogue communautaire ajoutera des services autour du pack — identité de créateur, publication, téléchargement, notation, commentaires, modération — mais ne changera pas le modèle d’exécution. Un pack communautaire doit emprunter le même pipeline de validation qu’un pack officiel, avec des politiques de confiance et de distribution supplémentaires.

## Décisions associées

- [DECISIONS/0001-data-driven-pack-boundary.md](DECISIONS/0001-data-driven-pack-boundary.md)
- [DECISIONS/0002-versioned-declarative-pack-format.md](DECISIONS/0002-versioned-declarative-pack-format.md)
- [DECISIONS/0006-stable-identities-and-content-migrations.md](DECISIONS/0006-stable-identities-and-content-migrations.md)
