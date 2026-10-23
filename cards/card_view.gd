class_name CardView
extends PanelContainer

signal card_clicked(card: ActionCard)

@onready var _title: Label = %Title
@onready var _description: Label = %Description
@onready var _effects: Label = %Effects
@onready var _button: Button = %Button

var card: ActionCard

func setup(p_card: ActionCard, placed: bool = false) -> void:
	card = p_card
	_title.text = card.title
	_description.text = card.description
	_effects.text = _format_effects(card)
	_button.disabled = placed
	_button.text = "Placée" if placed else "Placer"

func _format_effects(card: ActionCard) -> String:
	var lines: Array[String] = []
	for stat_id in card.get_effects():
		var amount: int = card.get_effects()[stat_id]
		if amount != 0:
			lines.append("%s %+d" % [stat_id, amount])
	return "\n".join(lines)

func _ready() -> void:
	_button.pressed.connect(_on_bouton_pressed)

func _on_bouton_pressed():
	card_clicked.emit(_title)
