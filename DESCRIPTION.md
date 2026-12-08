# Création de personnage

La scène [character_creation.tscn](character_creation/UI/character_creation.tscn) est la scène de démarrage du projet. Dans Godot, lancer le projet avec **F5**, choisir un rôle, puis répartir les points à l’aide des curseurs. La confirmation enregistre le personnage dans [created_player.tres](character_creation/Data/out/created_player.tres). Ce fichier sert de modèle aux autres scènes.

## Choix du rôle et répartition des points

Les trois rôles disposent chacun de **5 points** et de **300 €** au départ. L’argent est affiché au-dessus des points et conserve sa valeur pendant la création.

| Rôle | Santé mentale | Intelligence | Endurance | Discipline | Motivation |
|---|---:|---:|---:|---:|---:|
| Étudiant natif | 8 | 5 | 5 | 5 | 5 |
| Étudiant étranger | 6 | 8 | 5 | 5 | 8 |
| Étudiant résident | 7 | 7 | 5 | 6 | 8 |

Chaque cran ajouté coûte un point. Redescendre le curseur restitue le point investi. Le repère indique la valeur de départ du rôle, qui sert de minimum. Le maximum est **10**. Changer de rôle avant la confirmation recommence la répartition avec les valeurs du nouveau rôle.

## Effets et notifications

[CharacterDraft](character_creation/Data/character_draft.gd) combine les effets initiaux du rôle et ceux débloqués par les caractéristiques, sans doublons. Les seuils s’appliquent aux valeurs affichées pendant la création.

| Caractéristique | Bonus | Malus |
|---|---|---|
| Discipline | À partir de 8 → `disciplined` | Jusqu’à 3 → `undisciplined` |
| Motivation | À partir de 8 → `motivated` | Jusqu’à 3 → `unmotivated` |
| Endurance | À partir de 8 → `resilient` | Jusqu’à 3 → `delicate` |
| Santé mentale | — | Jusqu’à 2 → `run-down` |

La liste des effets actifs est visible dès le choix du rôle. Ensuite, lorsqu’un effet apparaît ou disparaît, une notification s’affiche à droite du portrait centré. Gagner un bonus ou perdre un malus affiche un message vert. Perdre un bonus ou gagner un malus affiche un message rouge. Les couleurs viennent des variantes `NotificationGood` et `NotificationBad` du [thème commun](Design/themes/theme_commun.tres).

Chaque message remplace le précédent, clignote deux fois et relance le décompte. Le fondu commence 10 secondes après son apparition et dure une seconde.

## Configuration et sauvegarde

- [PlayerRole](character_creation/Data/player_role.gd) définit le nom, le portrait, les valeurs de départ, les effets initiaux et la liste de cartes du rôle (`cards`). Pour proposer un nouveau rôle, créer une ressource `PlayerRole`, puis l’ajouter au tableau **Roles** de la scène dans l’inspecteur.
- [StatRow](character_creation/UI/stat_row.gd) transmet les mouvements de son curseur au brouillon. Celui-ci vérifie le budget et les limites, puis avertit l’interface via le signal `changed`.
- À la confirmation, `CharacterDraft.finish()` verrouille la répartition et crée un [Player](character_creation/Data/player.gd) contenant le rôle, les cinq valeurs finales, l’argent et les identifiants des effets. La logique de jeu peut ensuite utiliser ces identifiants pour appliquer les effets.
- [L’interface](character_creation/UI/character_creation.gd) enregistre une copie dans `res://character_creation/Data/out/created_player.tres`, en remplaçant le modèle précédent. Après une sauvegarde réussie, elle émet `character_created` sans argument et ouvre la scène **Next Scene** si elle est renseignée.

## Utiliser le personnage dans une autre scène

Ajouter ce script à un nœud de la scène de jeu. Le champ **Player File** de l’inspecteur permet de choisir le fichier généré. L’exemple le relit à l’ouverture de la scène pour récupérer la dernière création, même si ce chemin a déjà été chargé.

```gdscript
extends Node

@export_file("*.tres") var player_file: String = "res://character_creation/Data/out/created_player.tres"
var player: Player

func _ready() -> void:
    var template := ResourceLoader.load(player_file, "", ResourceLoader.CACHE_MODE_IGNORE) as Player
    if template == null:
        push_error("Impossible de charger le personnage : %s" % player_file)
        return
    player = template.copy()
```

Utiliser cette copie pour la partie et transmettre la même instance aux systèmes qui partagent la progression. Modifier son argent, ses caractéristiques ou ses listes d’effets préserve le modèle enregistré. `copy()` duplique aussi le rôle, mais les ressources externes référencées par celui-ci, comme le portrait ou une carte, peuvent rester partagées.

Le fichier fourni dans le dépôt peut correspondre à une création antérieure. Pour obtenir un modèle aux valeurs actuelles des rôles, confirmer un nouveau personnage dans l’éditeur.
