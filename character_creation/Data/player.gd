class_name Player
extends RefCounted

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
