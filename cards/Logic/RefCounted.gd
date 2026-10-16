class_name CardManager
extends RefCounted

signal availability_changed

var _all_cards: Array[ActionCard] = []
var _placed_ids: Array[StringName] = []
var _current_week: int = 1
var _current_profile: StringName = &""

func _init(cards: Array[ActionCard]) -> void:
	_all_cards = cards

## À appeler au début de chaque semaine (réinitialise les cartes placées)
func set_week(week: int, profile: StringName) -> void:
	_current_week = week
	_current_profile = profile
	_placed_ids.clear()
	availability_changed.emit()

## Cartes visibles/utilisables cette semaine, pour ce profil, pas encore placées
func get_available_cards() -> Array[ActionCard]:
	var result: Array[ActionCard] = []
	for card in _all_cards:
		if _matches_week_and_profile(card) and not _placed_ids.has(card.id):
			result.append(card)
	return result

## Uniquement les obligatoires encore à placer
func get_pending_mandatory_cards() -> Array[ActionCard]:
	var result: Array[ActionCard] = []
	for card in get_available_cards():
		if card.is_mandatory:
			result.append(card)
	return result

## Place une carte : applique ses effets et la retire du pool disponible
func place_card(card: ActionCard, target_player: Player) -> bool:
	if _placed_ids.has(card.id):
		return false
	card.apply_to(target_player)
	_placed_ids.append(card.id)
	availability_changed.emit()
	return true

func is_card_placed(card_id: StringName) -> bool:
	return _placed_ids.has(card_id)

## Condition pour pouvoir valider/passer à la semaine suivante
func can_advance_week() -> bool:
	return get_pending_mandatory_cards().is_empty()

func _matches_week_and_profile(card: ActionCard) -> bool:
	var week_ok: bool = card.week == -1 or card.week == _current_week
	var profile_ok: bool = card.profile == &"" or card.profile == _current_profile
	return week_ok and profile_ok
