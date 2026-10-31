extends Panel

var card_view_scene: PackedScene = preload("res://cards/CardView.tscn")
signal placer(ActionCard)
@onready var _cards: VBoxContainer = $Cartes

func _ready() -> void:
	_populate()

func _populate() -> void:
	for child in _cards.get_children():
		child.queue_free()

	for card in _get_cards():
		var view := card_view_scene.instantiate()
		_cards.add_child(view)
		view.setup(card)
		view.card_clicked.connect(_on_card_clicked)

func _get_cards() -> Array[ActionCard]:
	var result: Array[ActionCard] = []

	# Pour le moment des stand-in pour tester c1, c2, c3
	var c1 := ActionCard.new()
	c1.id = &"sport"
	c1.title = "Faire du sport"
	c1.description = "bobolo"
	c1.duration_hours = 1
	c1.effect_endurance = 2
	c1.effect_motivation = 1
	result.append(c1)

	var c2 := ActionCard.new()
	c2.id = &"reviser"
	c2.title = "Reviser"
	c2.description = "bobolo"
	c2.duration_hours = 2
	c2.effect_intelligence = 3
	c2.effect_mental_health = -1
	result.append(c2)

	var c3 := ActionCard.new()
	c3.id = &"dormir"
	c3.title = "Dormir"
	c3.description = "ronfle ronfle ronfle"
	c3.duration_hours = 3
	c3.effect_mental_health = 2
	c3.is_mandatory = true
	result.append(c3)

	return result

func _on_card_clicked(view: CardView) -> void:
	placer.emit(view.card)
	view.queue_free()
