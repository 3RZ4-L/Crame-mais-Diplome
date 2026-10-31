extends PanelContainer
const HAUTEUR_CRENEAU = 42.0

@onready var _titre: Label = $Titre
@onready var _bouton: Button = $Button

signal cellule_cliquee(coordonnees)
var coordonnees: Vector2i

func _on_bouton_pressed():
	cellule_cliquee.emit(coordonnees)

var action_card: ActionCard

func _ready() -> void:
	_bouton.visible = false
	_bouton.pressed.connect(_on_bouton_pressed)

func setup_from_card(card: ActionCard) -> void:
	action_card = card
	custom_minimum_size.y = card.duration_hours * HAUTEUR_CRENEAU
	if _titre != null:
		_titre.text = card.title + "\n" + card.format_effects()
	_bouton.visible = true


func setup(nom: String, duree: int) -> void:
	custom_minimum_size.y = duree * HAUTEUR_CRENEAU
	if _titre != null:
		_titre.text = nom

func setup_spacer(duree: int, creneau : int) -> void:
	custom_minimum_size.y = duree * HAUTEUR_CRENEAU
	if (creneau == 0 && duree > 1):
		custom_minimum_size.y = duree * HAUTEUR_CRENEAU + (2*duree-2)
	if _titre != null:
		_titre.text = ""
