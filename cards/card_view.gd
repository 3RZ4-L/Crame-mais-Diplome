class_name CardView
extends PanelContainer

signal card_clicked(view: CardView)

@onready var _title: Label = %Title
@onready var _description: Label = %Description
@onready var _effects: Label = %Effects
@onready var _button: Button = %Button

var card: ActionCard

func setup(c: ActionCard) -> void:
	card = c
	_title.text = card.title
	_description.text = card.description
	_effects.text = card.format_effects()
	_button.text = "Placer"

	var style := Palette.style_carte(Palette.couleur_carte(card), card.is_mandatory, true)
	style.set_content_margin_all(6)
	add_theme_stylebox_override("panel", style)
	_title.add_theme_color_override("font_color", Palette.c(&"texte"))
	_description.add_theme_color_override("font_color", Palette.c(&"texte_doux"))
	_effects.add_theme_color_override("font_color", Palette.c(&"dore_texte"))
	Palette.utiliser_theme_commun(_button)

func _ready() -> void:
	_button.pressed.connect(_on_bouton_pressed)

func _on_bouton_pressed():
	print("clic : nom carte = %s" % [_title.text])
	card_clicked.emit(self)
