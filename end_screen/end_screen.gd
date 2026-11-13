extends Control

## Scène lancée quand on clique sur "Rejouer" (à changer quand le menu principal sera branché)
const GAME_SCENE := "res://edt/Scenes/InterfaceEDT.tscn"

const COULEURS_FIN: Dictionary[String, Color] = {
	"Diplômé serein": Color(0.35, 0.80, 0.45),
	"Diplômé épuisé": Color(0.95, 0.70, 0.30),
	"Échec académique": Color(0.90, 0.40, 0.35),
	"Abandon pour santé mentale": Color(0.90, 0.40, 0.35),
}

@onready var _titre: Label = %Titre
@onready var _message: Label = %Message
@onready var _score: Label = %Score
@onready var _stats: Label = %Stats
@onready var _bouton_rejouer: Button = %BoutonRejouer

func _ready() -> void:
	var resultat: Dictionary = GameResult.dernier_resultat
	if resultat.is_empty():
		push_warning("Aucun résultat de partie : écran de fin lancé seul (valeurs de test).")
		resultat = {
			"fin": "Diplômé serein",
			"message": "Tu as ton diplôme et tu es en forme. Bravo !",
			"score": 1234,
			"sante": 8,
			"intelligence": 7,
			"argent": 1800
		}

	_titre.text = resultat["fin"]
	_titre.add_theme_color_override("font_color", COULEURS_FIN.get(resultat["fin"], Color.WHITE))
	_message.text = resultat["message"]
	_score.text = "Score : %d" % resultat["score"]
	_stats.text = "Santé mentale %d | Intelligence %d | Argent %d €" % [resultat["sante"], resultat["intelligence"], resultat["argent"]]
	_bouton_rejouer.pressed.connect(_on_rejouer)

func _on_rejouer() -> void:
	get_tree().change_scene_to_file(GAME_SCENE)
