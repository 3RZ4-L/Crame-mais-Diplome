extends Node

var _initial_player : Player = null

func store_player(created_player : Player)->void:
	_initial_player = created_player.copy()
	
func create_player_copy()->Player:
	if _initial_player == null:
		return null
	return _initial_player.copy()
