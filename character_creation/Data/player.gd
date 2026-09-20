class_name Player
extends RefCounted

signal stats_changed

const MAX_STAT: int = 10

const STAT_IDS: Array[StringName]=[
	&"menthal_health",
	&"intelligence",
	&"mobility",
	&"endurance",
	&"discipline",
	&"motivation"
]

var role: PlayerRole

var menthal_health: int
var intelligence: int
var mobility: int
var endurance: int
var discipline: int
var motivation: int
var money: int
var point: int

var buffs: Array[StringName] = []
var debuffs: Array[StringName] = []

## saves basic stats
var _initial_stats: Dictionary[StringName, int] = {}  

func _init(selected_role: PlayerRole) -> void:
	assert(selected_role != null, "Player requires a role.")
	
	role = selected_role
	
	menthal_health = role.base_mental_health
	intelligence = role.base_intelligence
	mobility = role.base_mobility
	endurance = role.base_endurance
	discipline = role.base_discipline
	motivation = role.base_motivation
	money = role.base_money
	point = role.starting_points
	
	buffs = role.starting_buffs
	debuffs = role.starting_debuffs
	
	for stat_id in STAT_IDS:
		_initial_stats[stat_id] = get_stat(stat_id)

func get_stat(stat_id: StringName)->int:
	return int(get(stat_id))

func get_initial_stat(stat_id: StringName)->int:
	return _initial_stats[stat_id]

func can_increase(stat_id: StringName)->bool:
	return(
		_initial_stats.has(stat_id) and point > 0 and get_stat(stat_id) < MAX_STAT
	)

func can_decrease(stat_id: StringName)->bool:
	return(
		_initial_stats.has(stat_id) and get_stat(stat_id) > get_initial_stat(stat_id)
	)

func change_stat(stat_id: StringName, amount:int)->bool:
	if amount == 1:
		if not can_increase(stat_id):
			return false
	elif amount == -1:
		if not can_decrease(stat_id):
			return false
	else:
		return false
	
	set(stat_id, get_stat(stat_id) + amount)
	point -= amount
	
	## emit() for update UI after changes
	stats_changed.emit()
	return true
