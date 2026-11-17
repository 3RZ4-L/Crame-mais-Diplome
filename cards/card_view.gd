class_name CardView
extends PanelContainer

signal card_clicked(view: CardView)

@onready var _title: Label = %Title
@onready var _description: Label = %Description
@onready var _effects: Label = %Effects
@onready var _button: Button = %Button

var card: ActionCard

const STAT_COULEURS: Dictionary[StringName, Color] = {
	&"mental_health": Color("809bce"),
	&"intelligence": Color("ccd5ae"),
	&"motivation": Color("cdc1ff"),
	&"money": Color("d9b26a"),
}

func couleur() -> Color:
	if card.is_mandatory :
		return Color("f4acb7")
	var effets := card.get_effects()
	var stat_id: StringName = &""
	var meilleur: int = 0
	for id in effets:
		var v: int = effets[id]
		if v <= 0:
			continue
		if v > meilleur:
			meilleur = v
			stat_id = id
	if stat_id == &"":
		return Color("d1cfe2")
	return STAT_COULEURS[stat_id]

func setup(c: ActionCard) -> void:
	card = c
	_title.text = card.title
	_description.text = card.description
	_effects.text = card.format_effects()
	_button.text = "Placer"
	
	var style := StyleBoxFlat.new()
	style.bg_color = couleur()
	add_theme_stylebox_override("panel", style)

func _ready() -> void:
	_button.pressed.connect(_on_bouton_pressed)

func _on_bouton_pressed():
	print("clic : nom carte = %s" % [_title.text])
	card_clicked.emit(self)
	
