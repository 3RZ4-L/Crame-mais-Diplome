extends Panel

var card_view_scene: PackedScene = preload("res://cards/CardView.tscn")

signal placer(ActionCard)
@onready var edt: Sprite2D = %Grille

@onready var _cards: VBoxContainer = $Cartes

func _ready() -> void:
	_populate()
	edt.replacer.connect(ajouter_carte)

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
	
	var paths := [
		"res://cards/Data/menage.tres",
		"res://cards/Data/nuit_blanche.tres",
		"res://cards/Data/prefecture.tres"
	]
	
	for path in paths:
		var card := load(path) as ActionCard
		if card:
			result.append(card)
	return result

func _on_card_clicked(view: CardView) -> void:
	placer.emit(view.card)
	view.queue_free()

func ajouter_carte(card: ActionCard):
	var view := card_view_scene.instantiate()
	_cards.add_child(view)
	view.setup(card)
	view.card_clicked.connect(_on_card_clicked)
	
