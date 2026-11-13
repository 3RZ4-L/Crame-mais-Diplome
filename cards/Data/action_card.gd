class_name ActionCard
extends Resource

## Valeurs provisoires, à valider avec l'équipe
const STAT_MIN: int = 0
const STAT_MAX: int = 10

@export var id: StringName = &""
@export var title: String = ""
@export_multiline var description: String = ""

@export var is_mandatory: bool = false
@export var profile: StringName = &""  # vide = concerne tous les profils

@export_group("Placement")
@export var beginnig: int = 1
@export var duration_hours: int = 1
@export_range(1, 5) var first_week: int = 1
@export var recurring: bool = true  # true = revient chaque semaine dès first_week ; false = uniquement à first_week

@export_group("Effets sur les stats")
@export var effect_mental_health: int = 0
@export var effect_intelligence: int = 0
@export var effect_mobility: int = 0
@export var effect_endurance: int = 0
@export var effect_discipline: int = 0
@export var effect_motivation: int = 0
@export var effect_money: int = 0

@export var name_effect: String = ""

func get_effects() -> Dictionary[StringName, int]:
	return {
		&"mental_health": effect_mental_health,
		&"intelligence": effect_intelligence,
		&"mobility": effect_mobility,
		&"endurance": effect_endurance,
		&"discipline": effect_discipline,
		&"motivation": effect_motivation,
		&"money": effect_money
	}

## Applique les effets de la carte sur un Player, en tenant compte
## de ses buffs/debuffs (discipline module les pertes de santé mentale,
## motivation module les gains d'intelligence). Les stats restent entre STAT_MIN et STAT_MAX.
func apply_to(target_player: Player) -> void:
	var effects := get_effects()

	for stat_id in effects:
		var amount: int = effects[stat_id]
		if amount == 0:
			continue
		amount = _apply_modifiers(stat_id, amount, target_player)
		var nouvelle_valeur: int = int(target_player.get(stat_id)) + amount
		if stat_id != &"money":
			nouvelle_valeur = clampi(nouvelle_valeur, STAT_MIN, STAT_MAX)
		target_player.set(stat_id, nouvelle_valeur)

func _apply_modifiers(stat_id: StringName, amount: int, target_player: Player) -> int:
	if stat_id == &"mental_health" and amount < 0:
		if target_player.buffs.has(&"disciplined"):
			amount = int(round(amount * 0.5))
		elif target_player.debuffs.has(&"undisciplined"):
			amount = int(round(amount * 1.5))
	elif stat_id == &"intelligence" and amount > 0:
		if target_player.buffs.has(&"motivated"):
			amount = int(round(amount * 1.5))
		elif target_player.debuffs.has(&"unmotivated"):
			amount = int(round(amount * 0.5))
	return amount

func format_effects() -> String:
	var lines: Array[String] = []
	for stat_id in get_effects():
		var amount: int = get_effects()[stat_id]
		if amount != 0:
			lines.append("%s %+d" % [stat_id, amount])
	return "\n".join(lines)
