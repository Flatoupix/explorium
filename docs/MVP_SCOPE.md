# Périmètre validé du MVP

## Statut

- Statut : validé
- Date de validation : 2026-08-03
- Produit : Explorium
- Autorité : synthèse des arbitrages validés avec le porteur du produit

Ce document constitue la référence opérationnelle pour commencer le développement. En cas d’ambiguïté avec une formulation historique d’un autre document, cette version validée prime jusqu’à la mise en cohérence de l’ensemble documentaire.

## Identité du produit

- Le nom officiel est **Explorium**.
- La vision et les cinq piliers du PRD sont validés.
- Explorium reste un jeu de déduction et de découverte, jamais un quiz ou une encyclopédie.
- L’identité générale retenue est **Expédition contemporaine**.

## Plateforme

- Android est la plateforme de lancement prioritaire.
- Le MVP cible les téléphones et tablettes Android.
- L’orientation prise en charge est le portrait uniquement.
- Les mises en page sont adaptatives entre téléphone et tablette.
- L’architecture Flutter/Dart conserve la possibilité d’un portage iOS ultérieur.
- iOS ne fait pas partie de la première cible de livraison.

## Modes du MVP

### Inclus

- Accueil.
- Liste et détail des collections.
- Mode Solo.
- Mode Deux Joueurs Local sur un appareil partagé.
- Écran de partie.
- Résolution de victoire ou défaite.
- Découverte.
- Collection personnelle locale.
- Consultation des fiches débloquées.

### Exclus

- Compte.
- Profil individuel.
- Backend.
- Synchronisation entre appareils.
- Mode Deux Joueurs Remote.
- Création communautaire de packs.
- Publicité et achats intégrés.
- Analytique ou télémétrie distante.

Le mode Remote, avec un profil et une progression propres à chaque joueur, est explicitement prévu comme évolution future. Il ne doit pas retarder le MVP.

## Packs initiaux

Le MVP contient deux packs officiels :

1. **Dinosaures** ;
2. **Consoles rétro**.

Chaque pack contient 32 cartes. Une partie sélectionne 24 cartes parmi ces 32 afin de renouveler les plateaux.

Le minimum universel permettant de déclarer un pack jouable reste fixé à 12 cartes.

### Dinosaures

- Direction artistique : illustration naturaliste organique.
- Rendu : réaliste, texturé et légèrement spectaculaire.
- Les anatomies, époques et informations doivent faire l’objet d’une vérification scientifique.
- Les visuels sont créés ou licenciés spécifiquement pour Explorium.

### Consoles rétro

- La collection utilise les noms réels des consoles commerciales.
- Direction artistique : pixel art revisité, moderne et cohérent.
- Les images promotionnelles officielles ne sont pas copiées.
- Les marques, logos, formes de produits et usages éditoriaux doivent faire l’objet d’un audit juridique avant publication.
- Un visuel non autorisé bloque la certification du pack.

### Langues

- Interface en français et en anglais.
- Les deux packs proposent leurs noms, questions et fiches dans les deux langues.
- Le français est la langue éditoriale de référence initiale ; l’anglais est une localisation complète, pas une traduction automatique en cours de partie.

## Certification des packs

- Le MVP accepte uniquement les packs officiels certifiés par Explorium.
- Un pack non certifié ou dont la signature est invalide est refusé.
- La certification couvre identité, version, intégrité, compatibilité, jouabilité, médias et provenance.
- Une progression conservée après désinstallation n’est restaurée que pour la même identité de pack certifiée.
- Les packs communautaires sont une évolution future nécessitant création, validation, modération et politique de confiance dédiées.

## Plateau et cartes

- Le plateau standard contient 24 cartes.
- Toutes les cartes affichent leur image et leur nom, quel que soit le pack.
- Le nom n’est pas configurable par le pack dans le MVP.
- Les cartes conservent leur position pendant la partie.
- Le joueur choisit une question dans une liste structurée fournie par le pack.
- Il n’existe ni saisie libre, ni interprétation par intelligence artificielle dans le MVP.
- La saisie naturelle pourra être étudiée plus tard comme raccourci vers une question structurée.

## Tentatives de proposition

- Chaque joueur ou partie Solo dispose de trois tentatives de proposition.
- Une proposition correcte termine la partie en victoire.
- Une proposition incorrecte consomme une tentative.
- La carte incorrectement proposée est éliminée, puisqu’elle est désormais connue comme fausse.
- La troisième proposition incorrecte termine la partie en défaite.
- Le nombre de tentatives restantes est toujours visible et accessible.
- Les tentatives ne sont ni une monnaie, ni une ressource persistante ; elles sont réinitialisées à chaque partie.

## Mode Solo

- L’application choisit la carte secrète.
- L’application répond aux questions.
- Après chaque réponse, l’application élimine automatiquement les cartes incompatibles.
- Une mauvaise proposition élimine automatiquement la carte proposée et permet de poursuivre s’il reste une tentative.
- La partie est sauvegardée après chaque transition stable.
- Une partie interrompue peut être reprise exactement au même état.
- Une victoire correcte peut débloquer la carte secrète.
- Une défaite conserve entièrement le mystère : la carte secrète, son nom, son image et sa fiche ne sont pas révélés.

## Mode Deux Joueurs Local

- Deux personnes jouent sur le même appareil.
- Chacune choisit secrètement une carte parmi le plateau commun.
- Chaque joueur possède son propre plateau et ses trois tentatives.
- Après le choix d’une question, l’application demande au joueur actif de la poser oralement.
- L’adversaire répond oralement pour préserver l’interaction sociale.
- Le joueur actif demande ensuite à l’application de vérifier ; l’application affiche la réponse officielle calculée.
- Le joueur actif élimine manuellement les cartes de son plateau en fonction de la réponse.
- L’application ne corrige pas automatiquement toutes les éliminations manuelles pendant le tour.
- Une mauvaise proposition consomme une tentative, élimine la carte proposée et termine immédiatement le tour.
- La troisième mauvaise proposition donne la victoire à l’adversaire.
- Une proposition correcte termine la partie en victoire.
- Une interruption ou fermeture met fin à une partie locale ; aucune reprise n’est proposée dans le MVP.
- Les écrans de confidentialité et le masquage en arrière-plan restent obligatoires.

## Découverte

- Seule une identification correcte débloque une carte.
- Voir une carte sur le plateau ne la débloque pas.
- Une mauvaise proposition ne la débloque pas.
- Une défaite ne révèle pas le secret et ne débloque rien.
- Une identification correcte en Solo ou en Deux Joueurs Local débloque la carte dans la collection de l’appareil.
- Une carte déjà découverte n’incrémente pas la progression une seconde fois.
- La fiche documentaire reste toujours facultative.

## Progression locale

- Le MVP possède une collection unique partagée par l’installation.
- Les noms temporaires du mode local ne créent pas de profils.
- Solo et multijoueur local alimentent la même collection.
- Une désinstallation de pack conserve les identités découvertes.
- Une réinstallation certifiée et compatible restaure la progression.
- Aucun historique ou profil de jeu n’est envoyé sur Internet.

## Identité visuelle

### Socle Explorium

- Direction : Expédition contemporaine.
- Base chromatique : bleu nuit et ivoire.
- Accents recommandés : ambre, corail et turquoise.
- Vocabulaire visuel : cartes, portails, boussole, coordonnées et découverte.
- Ton : moderne, chaleureux, ludique et non scolaire.
- Thèmes clair et sombre dès le MVP.
- Le thème suit Android par défaut et peut être choisi manuellement.

### Habillage des packs

Chaque pack peut personnaliser :

- palette d’accent ;
- textures et arrière-plans ;
- cadres et dos de cartes ;
- illustrations ;
- sons et animations d’ambiance autorisés.

Restent invariants :

- navigation ;
- emplacement et sens des actions ;
- règles ;
- composants accessibles ;
- vocabulaire essentiel ;
- structure des écrans.

## Architecture technique validée

- Flutter et Dart.
- Android en priorité, iOS possible plus tard.
- Monolithe modulaire avec domaine indépendant de Flutter.
- Fonctionnement local-first et entièrement hors ligne.
- Aucun backend au MVP.
- SQLite pour parties, tentatives, progression, migrations et catalogue installé.
- Fichiers locaux versionnés pour médias et packs.
- Packs JSON déclaratifs, versionnés et sans code exécutable.
- Aucun SDK d’analytique ou envoi de données de jeu.

## Première tranche verticale autorisée

Le premier incrément de développement est limité à :

1. fondation Flutter Android ;
2. chargement d’un pack Dinosaures de développement conforme au contrat ;
3. sélection de 24 cartes ;
4. plateau portrait adaptatif téléphone/tablette ;
5. noms et images visibles ;
6. questions structurées ;
7. réponses et élimination automatique en Solo ;
8. trois tentatives ;
9. victoire ou défaite sans révélation du secret ;
10. sauvegarde et reprise Solo.

Ne font pas partie de cette première tranche : fiches complètes, collection personnelle, pack Consoles rétro finalisé, multijoueur local, certification de production et mode Remote.

## Conditions de passage à la tranche suivante

- Le même moteur ne contient aucune connaissance des dinosaures.
- Le plateau fonctionne en portrait sur téléphone et tablette Android.
- Les questions et réponses sont entièrement issues du pack.
- Les éliminations automatiques sont exactes.
- Les trois tentatives et la défaite sans révélation sont testées.
- Une reprise restaure exactement plateau, secret, historique et tentatives.
- Aucun trafic réseau ni donnée distante n’est nécessaire.
- Les décisions documentées correspondent au comportement démontré.
