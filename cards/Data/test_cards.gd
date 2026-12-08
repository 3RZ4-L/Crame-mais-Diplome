extends Node

func _ready() -> void:
	var role: PlayerRole = load("res://character_creation/Data/etudiant_natif.tres")
	var base_stats: Dictionary[StringName, int] = {
		&"mental_health": 8,
		&"intelligence": 8,
		&"mobility": 5,
		&"endurance": 5,
		&"discipline": 5,
		&"motivation": 5
	}
	var player := Player.new(role, base_stats, 100, [], [])

	var menage: ActionCard = load("res://cards/Data/menage.tres")
	var prefecture: ActionCard = load("res://cards/Data/prefecture.tres")

	var manager := CardManager.new([menage, prefecture])
	manager.start_game(&"etudiant_etranger")

	while true:
		var week: int = manager.get_current_week()
		print("=== Semaine ", week, " ===")
		print("Cartes dispo : ", manager.get_available_cards().size())
		print("Obligatoires en attente : ", manager.get_pending_mandatory_cards().size())

		for mandatory_card in manager.get_pending_mandatory_cards():
			print("  -> Placement obligatoire : ", mandatory_card.title)
			manager.place_card(mandatory_card, player)

		print("mental_health : ", player.mental_health)

		if manager.is_last_week():
			print("Semaine finale atteinte, fin de la boucle.")
			break

		var advanced: bool = manager.advance_week()
		print("Passage à la semaine suivante ? ", advanced)
