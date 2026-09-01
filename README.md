# T4
## _Santé mentale et bien-être des étudiants en Europe après la crise sanitaire : enjeux de la mobilité et de la migration_

- Nom du groupe : Ouais
- Membres du groupe : 
  - Bastien ISNARD
  - Noah DUMANGIN
  - Elisabeth MAUPAS
- Liens vers les évaluations T4 :
  - [Lien vers l'évaluation de Bouhraoua Abderrahim](Evaluation-T4_Bouhraoua-Abderrahim.md)
  - [Lien vers l'évaluation de Guhmann Victor](Evaluation-T4_Guhmann-Victor.md)
  - [Lien vers l'évaluation de Niederlaender Guillaume](Evaluation-T4_Niederlaender-Guillaume.md)
  - [Lien vers l'évaluation de Tansel Salih](Evaluation-T4_Tansel-Salih.md)

## Sommaire
- [T4](#t4)
  - [_Santé mentale et bien-être des étudiants en Europe après la crise sanitaire : enjeux de la mobilité et de la migration_](#santé-mentale-et-bien-être-des-étudiants-en-europe-après-la-crise-sanitaire--enjeux-de-la-mobilité-et-de-la-migration)
  - [Sommaire](#sommaire)
  - [Présentation du projet](#présentation-du-projet)
    - [Cramé mais Diplômé](#cramé-mais-diplômé)
    - [Captures d'écran](#captures-décran)
    - [Procédures d'installation et d'exécution](#procédures-dinstallation-et-dexécution)
  - [Cahier des charges](#cahier-des-charges)
    - [Objectifs pédagogiques](#objectifs-pédagogiques)
    - [Objectifs pédagogiques avancés](#objectifs-pédagogiques-avancés)
      - [Références](#références)
    - [Description des fonctionnalités](#description-des-fonctionnalités)
      - [Gameplay](#gameplay)
        - [La gestion de l'emploi du temps](#la-gestion-de-lemploi-du-temps)
        - [Les trois jauges](#les-trois-jauges)
      - [Actions du joueur](#actions-du-joueur)
      - [Interface](#interface)
    - [Scénarios](#scénarios)
        - [Semaine 1 - Inscription](#semaine-1---inscription)
        - [Semaine 2 - Rentrée](#semaine-2---rentrée)
        - [Semaine 3 - Cours](#semaine-3---cours)
        - [Semaine 4 - Partiels](#semaine-4---partiels)
        - [Semaine 5 - Diplomation](#semaine-5---diplomation)
    - [Contraintes de développement](#contraintes-de-développement)
        - [Architecture](#architecture)
        - [Stockage des cartes](#stockage-des-cartes)
    - [Fonctionnalités et scénarios avancés](#fonctionnalités-et-scénarios-avancés)
    - [Glossaire](#glossaire)

## Présentation du projet

### Cramé mais Diplômé

**Un simulateur de la vie d'un étudiant en Europe**

_Cramé mais Diplômé_ est un simulateur de vie étudiante. Vous incarnez successivement trois profils d'étudiants : natif, étranger installé avant ses études ou étranger arrivé spécifiquement pour étudier. Vous devez réussir vos études tout en jonglant avec vos revenus, votre logement, vos démarches administratives et votre santé mentale.

Prendre un job étudiant, trouver un logement, jongler avec les démarches administratives : chaque décision du quotidien joue sur votre intégration, votre bien-être et vos résultats académiques, et révèle à quel point le statut migratoire transforme l'expérience étudiante.


### Captures d'écran

Écran de début de partie : 
![test](res/debutPartie.png)

Écran en cours de partie : 
![test](res/dansPartie.png)

Écran quand on obtient son diplôme : 
![test](res/etudeWin.png)

Écran quand on obtient pas son diplôme:
![test](res/etudeLose.png)

Écran de fin de partie:
![test](res/ecranFin.png)



### Procédures d'installation et d'exécution

Le jeu est déjà hébergé, vous pouvez y jouer [ici](https://crame-mais-diplome.vercel.app/).

Lien vers le [INSTALL.md](INSTALL.md) pour les instructions d'installation et d'exécution du jeu en local.

## Cahier des charges

### Objectifs pédagogiques

Les objectifs pédagogiques sont de permettre au joueur de comprendre :

- **Les déterminants sociaux de la santé mentale étudiante et leurs effets selon le statut.**
  - Le revenu, le mode de cohabitation et le statut migratoire influencent l'intégration sociale, la santé mentale et le parcours académique.
  - En incarnant un étudiant natif, résident ou en mobilité, le joueur expérimente que le cumul de contraintes financières, administratives et sociales exacerbe l'isolement, les troubles de santé mentale et le risque d'échec académique des étudiants étrangers.

- **La mécanique d'accumulation des facteurs de stress.**
   - Ce n'est pas un événement unique qui provoque une rupture, mais l'accumulation de petites contraintes (démarches administratives, logement, alimentation, discrimination, isolement) qui, combinées, dégradent progressivement la santé mentale.

### Objectifs pédagogiques avancés

- **La progression des troubles de santé mentale : du stress à la dépression.**
   - Le stress chronique non résolu mène à l'anxiété, qui, combinée à d'autres facteurs de vulnérabilité, peut évoluer vers la dépression, une trajectoire que le joueur peut prévenir ou subir selon ses choix.

- **L'impact de la crise sanitaire comme point de rupture.**
   - La crise sanitaire a aggravé et révélé les fragilités préexistantes de la santé mentale étudiante, en particulier pour les étudiants les plus isolés ou les moins soutenus institutionnellement.

- **L'interaction entre santé mentale et réussite académique.**
   - Une santé mentale dégradée réduit la capacité à étudier, à s'intégrer et à faire face aux obstacles, créant un cercle vicieux entre mal-être et échec académique que le joueur doit apprendre à rompre.

#### Références

- Tom PERRET, doctorant en démographie, porteur de la thèse _"Santé mentale et bien-être des étudiants en Europe après la crise sanitaire : enjeux de la mobilité et de la migration"_

- [Définition des concepts en santé mentale](https://www.nightline.fr/) - Nightline

- [Les chiffres de la mobilité internationale](https://chiffrescles2025.campusfrance.org/) - Campus France (2025)

### Description des fonctionnalités

#### Gameplay

Vous jouez une année universitaire, découpée en 5 semaines clés : l'inscription, la rentrée, les cours, les partiels, et une dernière semaine de cours, avant la remise des diplômes si vous l'avez mérité.

##### La gestion de l'emploi du temps

Chaque semaine, vous disposez d'un nombre limité d'actions. Certaines sont libres comme réviser, se reposer, sociabiliser. D'autres sont imposées comme se trouver un logement ou selon votre profil, devoir aller à la préfecture.

##### Les trois jauges

Trois indicateurs reflètent votre situation à tout moment :

- **Argent** : nécessaire pour couvrir vos dépenses courantes. Tomber à zéro contraint vos choix et aggrave tout le reste.
- **Réussite académique** : dépend du temps consacré aux études et de votre état général. Elle est évaluée à chaque partiel.
- **Santé mentale** : **la jauge centrale**. Elle se dégrade sous l'effet des contraintes accumulées. Si elle atteint zéro, vous décrochez.

Atteindre la remise des diplômes exige de maintenir les trois jauges au-dessus du seuil critique jusqu'à la fin de l'année. Si la santé mentale tombe à zéro à n'importe quel moment, la partie s'arrête immédiatement. Si la réussite académique est insuffisante, vous n'aurez pas votre diplôme.

#### Actions du joueur

Chaque semaine, le joueur choisit 5 actions parmi un ensemble d'actions disponibles, certaines lui sont imposées. Trois catégories d'actions structurent la semaine :

- **Actions libres** : le joueur les choisit selon ses priorités : réviser, se reposer, socialiser, chercher un job, etc.
- **Actions imposées par le profil** : certaines démarches sont obligatoires uniquement pour les étudiants étrangers, comme le renouvellement des titres de séjour en préfecture.
- **Actions contraintes par des choix antérieurs** : certaines décisions passées créent des obligations futures. Un job accepté doit être maintenu, un logement trouvé doit être payé, etc.

Chaque action effectuée ou ignorée a des conséquences sur les trois indicateurs, ces conséquences ne sont pas affichées pour le joueur (seulement vue dans les résultats à la fin de la semaine).

#### Interface

Un écran de démarrage explique la situation dans laquelle le joueur va évoluer.

Un profil avec une explication de la situation de l'étudiant. (Explication des profils natifs, résidents et mobilité)

Les règles sont accessibles en haut de la partie "jeu". Le tableau de bord affiche en temps réel les trois jauges : santé mentale et réussite académique sous forme de barres de progression, argent sous forme de solde, ainsi que le nombre de semaines restantes avant la remise des diplômes.

La zone de jeu présente les actions possibles sous forme de cartes organisées sur deux rangées. Une fois ses choix effectués, le joueur valide sa sélection via le bouton Valider, ce qui déclenche le passage à la semaine suivante.

À chaque fin d'année pour un étudiant, le joueur voit un affichage du récapitulatif de ses jauges ainsi que le résultat (s'il a réussi son diplôme ou non). 

Enfin un écran de fin qui permet de recommencer une partie.

### Scénarios

L'année universitaire se déroule en 5 semaines clés, chacune introduisant de nouvelles actions et contraintes. Les trois profils traversent les mêmes semaines, mais avec des obligations et des marges de manœuvre différentes.

Prenons l'exemple d'un étudiant étranger Résident, arrivé dans le pays avant ses études, que l'on appellera "Max" :

##### Semaine 1 - Inscription

Max doit s'inscrire à l'université et chercher un logement. Les options abordables sont rares, et faute de garant local, plusieurs dossiers sont refusés. Il finit par trouver une chambre en résidence universitaire et s'inscrit au CROUS pour alléger le loyer. À partir de cette semaine, le loyer est prélevé automatiquement chaque semaine.

##### Semaine 2 - Rentrée

Les cours commencent. L'étudiant doit également entamer les démarches de renouvellement de son titre de séjour, une obligation qui prend beaucoup de temps et entame sa santé mentale. Il n'a pas le temps de s'intégrer ni d'envisager un job étudiant.

##### Semaine 3 - Cours

Le rythme s'intensifie. Entre les cours obligatoires et les révisions, il reste peu de temps disponible. L'argent commence à manquer mais ce n'est pas encore grave, donc le job étudiant reste optionnel. Il choisit donc de tenter de s'intégrer socialement tout en cherchant un job.

##### Semaine 4 - Partiels

Les partiels approchent et les révisions deviennent obligatoires. Le titre de séjour n'est toujours pas renouvelé, ce qui génère un stress supplémentaire. L'argent est tombé bas, son job empiète sur le temps de révision. La réussite académique baisse. La santé mentale aussi.

##### Semaine 5 - Diplomation

L'étudiant passe l'examen dans un état de fatigue avancé. Ses résultats sont juste suffisants : il est diplômé, mais de justesse. Le jeu affiche un bilan des décisions qui ont pesé sur son parcours : l'absence d'entourage en semaine 2, et le cumul emploi-révisions en semaine 4.


### Contraintes de développement

##### Architecture

L'application suit une architecture de type **_MVC_** (Modèle-Vue-Contrôleur).

##### Stockage des cartes

Les cartes d'actions sont stockées en dur dans le code sous forme de structures de données.

Chaque carte contient : 
- un identifiant
- un titre
- une description
- une semaine d'apparition
- un profil concerné (optionnel)
- les effets sur les jauges
- des contraintes éventuelles
- des conséquences persistantes (optionnel)

### Fonctionnalités et scénarios avancés
> Elles ne sont pas présentes dans notre prototype mais sont à développer pour le T3 l'année prochaine.

**_Spécificités de l'application_**
Aucunes vous êtes libre de choisir le type d'application. 

**_Statuts du joueur_**

Le joueur pourra acquérir des statuts :
- Stressé
- Isolé
- Fatigué
- Soutenu
- Endetté
- Intégré socialement

Chaque statut modifie les effets des cartes.

**_Système de score final_**

Score basé sur la santé mentale finale, la réussite académique, la situation financière et l'intégration sociale.

Avec les différentes fins associées :

- Diplômé serein
- Diplômé épuisé
- Échec académique
- Abandon pour santé mentale
- Réorientation

**_Trouble de santé mentale_**

Le joueur peut développer un trouble de santé mentale (anxiété, dépression) qui modifie une des règles du jeu : le nombre d'actions disponibles. Être dans un de ces états réduit le nombre d'actions possibles par semaine.


### Glossaire 
**_Déterminants sociaux de la santé mentale_** : Facteurs sociaux, économiques et environnementaux qui influencent la santé mentale d'une personne. Ici ce sont le revenu, le logement (chez les parents, seul ou en collocation) et le statut migratoire (natif ou étranger).

**_Étudiant natif_** : Étudiant qui a toujours vécu dans le pays où il étudie.

**_Étudiant résident_** : Étudiant qui a migré dans le pays pour des raisons autres que les études (famille, travail) et qui s'y est installé avant de commencer son cursus universitaire.

**_Étudiant en mobilité_** : Étudiant qui a migré spécifiquement pour poursuivre des études dans un pays étranger.

**_Facteur de vulnérabilité_** : Caractéristique ou condition qui rend une personne plus susceptible de développer des troubles de santé mentale lorsqu'elle est exposée à des facteurs de stress.

**_Un garant local_** : personne physique résidant dans le même pays (voire la même région) que le logement loué, qui s'engage à payer le loyer à la place du locataire si celui-ci ne peut plus le faire.

**_MVC (Model-View-Controller)_** : modèle d'architecure logicielle, où le code est clairement divisé en 3 parties : 
  - Le modèle gère la logique et les données
  - La vue gère l'affichage et les entrées utilisateur
  - Le contrôleur fait le lien entre les deux. 
Cette séparation facilite la réutilisabilité du code et la maintenabilité.
Cf cours de A31 - Architecture logicielle