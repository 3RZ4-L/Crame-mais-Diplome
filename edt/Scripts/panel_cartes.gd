class_name PanelCartes
extends Panel

signal placer(card: ActionCard)

const CARD_PATHS: Array[String] = [
	"res://cards/Data/menage.tres",
	"res://cards/Data/nuit_blanche.tres",
	"res://cards/Data/prefecture.tres",
]

var card_view_scene: PackedScene = preload("res://cards/CardView.tscn")
var manager: CardManager
var player: Player

@onready var _cards: VBoxContainer = $Cartes

func _ready() -> void:
	player = GameSession.create_player_copy()
	if player == null:
		push_warning("Aucun personnage dans GameSession : joueur de test (rôle etudiant_etranger).")
		player = _make_test_player()

	var profile: StringName = &""
	if player.role != null:
		profile = player.role.id

	manager = CardManager.new(_load_cards())
	manager.start_game(profile)
	manager.availability_changed.connect(_populate)
	_populate()
	_print_stats("Départ")

## Joueur de test : valeurs lues telles quelles sur le rôle d'Oleksii
func _make_test_player() -> Player:
	var role: PlayerRole = load("res://character_creation/Data/etudiant_etranger.tres")
	var stats: Dictionary[StringName, int] = {
		&"mental_health": role.base_mental_health,
		&"intelligence": role.base_intelligence,
		&"mobility": role.base_mobility,
		&"endurance": role.base_endurance,
		&"discipline": role.base_discipline,
		&"motivation": role.base_motivation
	}
	return Player.new(role, stats, role.base_money, role.starting_buffs, role.starting_debuffs)

func _load_cards() -> Array[ActionCard]:
	var result: Array[ActionCard] = []
	for path in CARD_PATHS:
		var card: ActionCard = load(path)
		result.append(card)
	return result

func _populate() -> void:
	for child in _cards.get_children():
		child.queue_free()

	for card in manager.get_available_cards():
		var view: CardView = card_view_scene.instantiate()
		_cards.add_child(view)
		view.setup(card)
		view.card_clicked.connect(_on_card_clicked)

func _on_card_clicked(view: CardView) -> void:
	placer.emit(view.card)

## Appelé par l'EDT une fois la carte réellement posée dans la grille
func valider_placement(card: ActionCard) -> void:
	if manager.place_card(card, player):
		_print_stats("Après « %s »" % card.title)

func _print_stats(label: String) -> void:
	print("[%s] santé mentale=%d | intelligence=%d | mobilité=%d | endurance=%d | discipline=%d | motivation=%d | argent=%d" % [
		label, player.mental_health, player.intelligence, player.mobility,
		player.endurance, player.discipline, player.motivation, player.money
	])
