Le module **`character_creation`** permet de choisir un rôle, de répartir des points et de créer un personnage. L’Autoload **`GameSession`** conserve ses données initiales et fournit des copies aux autres systèmes du jeu.

| Élément | Responsabilité |
|---|---|
| `PlayerRole` | Définit un rôle : nom, portrait, caractéristiques de base, argent, points disponibles et effets initiaux. |
| `CharacterDraft` | Gère la préparation du personnage : répartition des points, limites et sélection des buffs/debuffs. |
| `Player` | Contient les données du personnage créé. Sa méthode `copy()` produit une copie indépendante de ses données de jeu. |
| `character_creation` | Gère l’interface, le choix du rôle et la confirmation. |
| `StatRow` | Affiche une caractéristique et transmet les demandes d’augmentation ou de diminution. |

**Fonctionnement de la création**

1. Le rôle sélectionné initialise un `CharacterDraft`. Changer de rôle avant confirmation recommence la répartition.
2. Chaque augmentation coûte un point. Annuler une augmentation restitue un point.
3. Une caractéristique ne peut pas descendre sous sa valeur de départ ni dépasser **10**.
4. Les effets du rôle sont complétés par les effets conditionnels suivants :

   | Condition | Effet ajouté |
   |---|---|
   | Discipline > 7 | `disciplined` |
   | Discipline < 4 | `undisciplined` |
   | Motivation > 7 | `motivated` |
   | Motivation < 4 | `unmotivated` |

5. La confirmation appelle `finish()`, qui crée un `Player` et verrouille la préparation. L’interface enregistre ensuite ce personnage dans `GameSession` et émet le signal `character_created`, sans argument.

Les effets sont enregistrés sous forme d’identifiants. Leur application pendant le jeu, ainsi que la conversion éventuelle des caractéristiques ×10, restent à la charge de la logique de jeu.

**Utilisation de `GameSession`**

L’Autoload reste disponible lors des changements de scène.

- `store_player(created_player)` conserve une copie des données initiales.
- `create_player_copy()` retourne une nouvelle copie de ces données, ou `null` si aucun personnage n’a été enregistré.

Exemple dans une autre scène :

```gdscript
extends Node

@export var player_template: Player

var player: Player

func _ready() -> void:
	player = GameSession.create_player_copy()

	if player == null and player_template != null:
		player = player_template.copy()

	if player == null:
		push_error("Assign Player Template in the Inspector.")
		return
```

Cette modification concerne uniquement la copie obtenue. Les caractéristiques, l’argent, les listes d’effets et les paramètres du rôle sont indépendants. La texture externe du portrait peut rester partagée.

**Chaque appel crée une copie distincte à partir de l’état initial.** Pour partager la progression entre plusieurs systèmes, créer une seule copie de travail et leur transmettre cette même instance.

Les données de `GameSession` restent en mémoire pendant l’exécution ; elles ne constituent pas une sauvegarde sur disque.
