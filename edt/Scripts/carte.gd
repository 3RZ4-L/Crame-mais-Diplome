extends Control
const HAUTEUR_CRENEAU = 44.0

@onready var _titre: Label = $Titre

signal cellule_cliquee(coordonnees)
var coordonnees: Vector2i

func _ready()->void:
	$Bouton.pressed.connect(_on_bouton_pressed)

func _on_bouton_pressed():
	cellule_cliquee.emit(coordonnees)

var action_card: ActionCard
signal carte_cliquee(view: Control)
func setup_from_card(card: ActionCard) -> void:
	action_card = card
	custom_minimum_size.y = card.duration_hours * 40.0
	if _titre != null:
		_titre.text = card.title
	tooltip_text = card.description


func setup(nom: String, duree: int) -> void:
	custom_minimum_size.y = duree * 40.0
	if _titre != null:
		_titre.text = nom
	else:
		var l := Label.new()
		l.name = "LabelSecours"
		l.text = nom
		add_child(l)

func setup_spacer(duree: int, creneau : int) -> void:
	custom_minimum_size.y = duree * HAUTEUR_CRENEAU
	if (creneau == 0 && duree > 1):
		custom_minimum_size.y = duree * HAUTEUR_CRENEAU + (2*duree-2)
	if _titre != null:
		_titre.text = ""
	else:
		pass
