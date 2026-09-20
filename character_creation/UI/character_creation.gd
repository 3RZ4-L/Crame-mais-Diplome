extends Control

const STAT_ROW_SCENE: PackedScene = preload("res://character_creation/UI/stat_row.tscn")

const STAT_TITLES: Dictionary[StringName, String] = {
	&"menthal_health" : "Santé mentale",
	&"intelligence" : "Intelligence",
	&"mobility" : "Mobilité",
	&"endurance" : "Endurance",
	&"discipline" : "Discipline",
	&"motivation" : "Motivation"
}

@export var selected_role: PlayerRole

var player: Player
var stat_rows: Array[StatRow] = []

@onready var points_label: Label = $Margin/Content/Points
@onready var portrait: TextureRect = $Margin/Content/Portrait
@onready var role_label: Label = $Margin/Content/Role

@onready var stats_container: VBoxContainer = \
	$Margin/Content/StatsScroll/Stats

func _ready() -> void:
	if(selected_role == null):
		push_error("Assign Selected Role in the Inspector.")
		return
	
	player = Player.new(selected_role)
	
	for stat_id in Player.STAT_IDS:
		var row: StatRow = STAT_ROW_SCENE.instantiate()
		
		stats_container.add_child(row)
		row.setup(stat_id, STAT_TITLES[stat_id])
		
		row.change_requested.connect(_on_change_requested)
		stat_rows.append(row)
	
	player.stats_changed.connect(_refresh_ui)
	_refresh_ui()
	
	if player.role.portrait != null:
		portrait.texture = player.role.portrait

func _on_change_requested(stat_id: StringName, amount: int)->void:
	player.change_stat(stat_id, amount)

func _refresh_ui()->void:
	role_label.text = "Classe choisie : %s" % player.role.display_name
	points_label.text = "Vous avez : %d points" % player.point
	
	for row in stat_rows:
		row.update_view(
			player.get_stat(row.stat_id),
			player.get_initial_stat(row.stat_id),
			player.MAX_STAT,
			player.point
		)
