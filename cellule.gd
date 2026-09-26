extends Panel
const HAUTEUR_CRENEAU = 40.0

@onready var label: Label = $Label

signal cellule_cliquee(coordonnees)
var coordonnees: Vector2i

func _ready()->void:
	$Bouton.pressed.connect(_on_bouton_pressed)

func _on_bouton_pressed():
	cellule_cliquee.emit(coordonnees)

func setup(nom: String, duree: int) -> void:
	custom_minimum_size.y = duree * 40.0
	if label != null:
		label.text = nom
	else:
		push_warning("Label introuvable dans Cellule.tscn — texte ignoré : " + nom)
		_afficher_texte_secours(nom)

func setup_spacer(duree: int) -> void:
	custom_minimum_size.y = duree * 40.0
	if label != null:
		label.text = ""
	else:
		pass

func _afficher_texte_secours(texte: String) -> void:
	var l := Label.new()
	l.name = "LabelSecours"
	l.text = texte
	add_child(l)
