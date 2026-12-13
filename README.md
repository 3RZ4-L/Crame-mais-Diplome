# Cramé mais Diplômé

Jeu sérieux 2D réalisé avec Godot 4 (GDScript) dans le cadre du projet T3 (BUT2 Informatique, IUT Robert Schuman, Université de Strasbourg). Équipe « Les 3 (trois) Mousquetaires », groupe PET26-T3-F.

## Objectif pédagogique

Sensibiliser les étudiants à la santé mentale et au bien-être étudiant après la crise sanitaire, et leur faire découvrir les difficultés liées à la mobilité et à la migration étudiante. Selon son profil (étudiant natif, résident ou étranger), le joueur subit des contraintes différentes (démarches administratives, argent, fatigue) qu'il doit concilier avec ses études. Le jeu s'adresse principalement aux étudiants de première année du département informatique d'Illkirch.

## Modèle de jeu

Jeu de gestion d'emploi du temps par cartes, sur cinq semaines. Le joueur crée d'abord son personnage, puis il place chaque semaine des cartes d'actions (réviser, faire du sport, sortir entre amis, travailler, faire des démarches...) dans une grille de créneaux de 30 minutes. Chaque carte modifie les caractéristiques du personnage : santé mentale, intelligence, endurance, discipline, motivation et argent. L'objectif est d'arriver au bout des cinq semaines avec son diplôme, sans s'épuiser.

## Comment jouer

1. Menu principal : « Commencer ».
2. Création du personnage : choisir un profil, répartir ses points, puis confirmer. Le profil donne des valeurs de départ et des bonus ou des malus.
3. Emploi du temps : cliquer sur « Placer » sur une carte pour la poser dans la grille, cliquer sur une carte déjà posée pour la retirer. Les cartes obligatoires (inscription, logement, préfecture pour les étudiants étrangers) doivent être placées avant de valider la semaine.
4. Une nuit blanche rapporte de l'intelligence et de la motivation, mais le lendemain matin est perdu : une sieste remplace les cours.
5. À la fin de la cinquième semaine, « Passer les examens » affiche la fin de partie et le score. La partie s'arrête plus tôt si la santé mentale tombe à zéro.

La touche F11 active le plein écran.

## Lancer le projet

- Installer Godot 4.7 (rendu « Compatibility ») : https://godotengine.org
- Ouvrir le dossier du projet (fichier `project.godot`) dans Godot, puis appuyer sur F5.
- Des préréglages d'export pour Windows, Linux et macOS sont fournis (menu Projet, Exporter).

## Organisation du dépôt

- `main_menu/` : menu principal et réglages sonores.
- `character_creation/` : création du personnage (voir `DESCRIPTION.md`).
- `cards/` : cartes d'actions, gestionnaire de cartes et calcul de la fin de partie.
- `edt/` : emploi du temps, panneau de cartes et barre d'informations.
- `end_screen/` : écran de fin et score.
- `audio/` et `Design/` : musique, effets sonores, thème graphique et images.

## Équipe

- Erza Lushtaku : responsable d'équipe, logique du jeu et emploi du temps.
- Oleksii Dovbysh : menu principal, création du personnage, sons et thème graphique.
- Mounir Chargui : cartes d'actions, retrait des cartes et écran de fin.

## Licence et crédits

Logiciel sous licence d'utilisation propriétaire : voir le fichier `LICENSE`. Les composants tiers (moteur Godot, sous licence MIT) sont crédités dans `THIRD_PARTY_NOTICES.txt`.
