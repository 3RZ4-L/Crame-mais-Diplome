class_name CardManager
extends RefCounted

signal availability_changed
signal week_advanced(new_week: int)

const MAX_WEEK: int = 5

var _all_cards: Array[ActionCard] = []
var _placed_ids: Array[StringName] = []
var _current_week: int = 1
var _current_profile: StringName = &""

func _init(cards: Array[ActionCard]) -> void:
	_all_cards = cards

## À appeler une seule fois, au début de la partie
func start_game(profile: StringName) -> void:
	_current_profile = profile
	_current_week = 1
	_placed_ids.clear()
	availability_changed.emit()

func get_available_cards() -> Array[ActionCard]:
	var result: Array[ActionCard] = []
	for card in _all_cards:
		if _matches_week_and_profile(card) and not _placed_ids.has(card.id):
			result.append(card)
	return result

func get_pending_mandatory_cards() -> Array[ActionCard]:
	var result: Array[ActionCard] = []
	for card in get_available_cards():
		if card.is_mandatory:
			result.append(card)
	return result

func place_card(card: ActionCard, target_player: Player) -> bool:
	if _placed_ids.has(card.id):
		return false
	card.apply_to(target_player)
	_placed_ids.append(card.id)
	availability_changed.emit()
	return true

func is_card_placed(card_id: StringName) -> bool:
	return _placed_ids.has(card_id)

func can_advance_week() -> bool:
	return get_pending_mandatory_cards().is_empty()

func get_current_week() -> int:
	return _current_week

func is_last_week() -> bool:
	return _current_week >= MAX_WEEK

## Passe à la semaine suivante si les obligatoires sont réglées.
## Réinitialise les cartes placées : les cartes "recurring" redeviennent dispo.
func advance_week() -> bool:
	if not can_advance_week():
		return false
	if is_last_week():
		return false
	_current_week += 1
	_placed_ids.clear()
	week_advanced.emit(_current_week)
	availability_changed.emit()
	return true

func _matches_week_and_profile(card: ActionCard) -> bool:
	var week_ok: bool
	if card.recurring:
		week_ok = _current_week >= card.first_week
	else:
		week_ok = _current_week == card.first_week
	var profile_ok: bool = card.profile == &"" or card.profile == _current_profile
	return week_ok and profile_ok
