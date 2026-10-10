class_name CharacterDraft
extends RefCounted

signal changed

const MAX_STAT : int = 10

const STAT_IDS : Array[StringName] = [
	&"mental_health",
	&"intelligence",
	&"mobility",
	&"endurance",
	&"discipline",
	&"motivation"
]

var _role : PlayerRole

var _base_stats: Dictionary[StringName, int]
var _bonuses: Dictionary[StringName, int] = {}

var _starting_points: int
var _starting_money: int

var _role_buffs: Array[StringName]
var _role_debuffs : Array[StringName]

var _completed : bool = false

func _init(selected_role: PlayerRole)-> void:
	assert(selected_role != null, "CharacterDraft requires a role.")
	
	_role = selected_role
	
	_base_stats = {
		&"mental_health" : selected_role.base_mental_health,
		&"intelligence" : selected_role.base_intelligence,
		&"mobility" : selected_role.base_mobility,
		&"endurance" : selected_role.base_endurance,
		&"discipline" : selected_role.base_discipline,
		&"motivation" : selected_role.base_motivation
	}
	
	_starting_points = selected_role.starting_points
	_starting_money = selected_role.base_money
	
	_role_buffs = selected_role.starting_buffs.duplicate()
	_role_debuffs = selected_role.starting_debuffs.duplicate()
	
	for stat_id in STAT_IDS:
		_bonuses[stat_id] = 0
		
func get_role() -> PlayerRole:
	return _role

func get_stat(stat_id : StringName)->int:
	return _base_stats[stat_id] + _bonuses[stat_id]
	
func get_base_stat(stat_id : StringName) ->int:
	return _base_stats[stat_id]
	
func get_available_points() -> int:
	var spent : int = 0
	for bonus in _bonuses.values():
		spent += bonus
	return _starting_points - spent
	
func get_remaining_money()->int:
	match get_transport_buff():
		&"Has a car":
			return _starting_money - 2000
		&"Has a bike":
			return _starting_money - 300
	return _starting_money
	
func is_complete()->bool:
	return _completed
	
func can_increase(stat_id: StringName)->bool:
	return(not _completed
	and _base_stats.has(stat_id)
	and get_available_points() > 0
	and get_stat(stat_id) < MAX_STAT)

func can_decrease(stat_id : StringName)->bool:
	return not _completed and  _bonuses.get(stat_id, 0) > 0
	
func change_stat(stat_id : StringName, amount: int)->bool:
	if amount == 1:
		if not can_increase(stat_id):
			return false;
	elif amount == -1:
		if not can_decrease(stat_id):
			return false;
	else:
		return false
	
	_bonuses[stat_id] += amount
	changed.emit()
	return true

func get_buffs()-> Array[StringName]:
	var conditional:Array[StringName] = []
	
	if get_stat(&"discipline") > 7:
		conditional.append(&"disciplined")
		
	if get_stat(&"motivation") > 7:
		conditional.append(&"motivated")
		
	var transport := get_transport_buff()
	if transport != &"":
		conditional.append(transport)
		
	return _merge_effects(_role_buffs, conditional)
	
func get_debuffs()->Array[StringName]:
	var conditioanl : Array[StringName] = []
	
	if get_stat(&"discipline") < 4:
		conditioanl.append(&"undisciplined")
		
	if get_stat(&"motivation") < 4:
		conditioanl.append(&"unmotivated")
		
	return _merge_effects(_role_debuffs, conditioanl)
	
func get_transport_buff()->StringName:
	var mobility := get_stat(&"mobility")
	
	if mobility == 10 and _starting_money >= 2000:
		return &"Has a car"
	elif mobility >= 8 and _starting_money >= 300:
		return &"Has a bike"
	return &""
	
func _merge_effects(
	inherited: Array[StringName],
	conditional: Array[StringName]
) -> Array[StringName]:
	var result: Array[StringName] = []
	
	for effect_id in inherited + conditional:
		if not result.has(effect_id):
			result.append(effect_id)
			
	return result
	
func finish()->Player:
	if _completed:
		return null
		
	var final_stats : Dictionary[StringName, int] = {}
	
	for stat_id in STAT_IDS:
		final_stats[stat_id] = get_stat(stat_id)
		
	var result := Player.new(
		_role,
		final_stats,
		get_remaining_money(),
		get_buffs(),
		get_debuffs()
	)
	
	_completed = true;
	changed.emit()
	
	return result
