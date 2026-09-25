class_name Player
extends RefCounted

var role: PlayerRole

var mental_health : int
var intelligence : int
var mobility : int
var endurance : int
var discipline : int
var motivation : int
var money : int

var buffs : Array[StringName]
var debuffs : Array[StringName]

func _init(
	selected_role : PlayerRole,
	stats : Dictionary[StringName, int],
	starting_money : int,
	active_buffs : Array[StringName],
	active_debuffs : Array[StringName]
) -> void:
	role = selected_role
	mental_health = stats[&"mental_health"]
	intelligence = stats[&"intelligence"]
	mobility = stats[&"mobility"]
	endurance = stats[&"endurance"]
	discipline = stats[&"discipline"]
	motivation = stats[&"motivation"]
	money = starting_money
	
	buffs = active_buffs.duplicate()
	debuffs = active_debuffs.duplicate()

func copy()->Player:
	var stats: Dictionary[StringName, int]={
		&"mental_health" : mental_health,
		&"intelligence" : intelligence,
		&"mobility" : mobility,
		&"endurance" : endurance,
		&"discipline" : discipline,
		&"motivation" : motivation
	}
	
	var role_copy : PlayerRole = null
	
	if role != null:
		role_copy = role.duplicate(true) as PlayerRole
	
	return Player.new(
		role_copy,
		stats,
		money,
		buffs,
		debuffs
	)
