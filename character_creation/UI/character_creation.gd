extends Control

@export var selected_role: PlayerRole

var player: Player

@onready var lblPoints: Label = $Margin/Content/Points
@onready var portrait: TextureRect = $Margin/Content/Portrait

@onready var health_bar: ProgressBar = \
	$Margin/Content/Stats/StatRow/Controls/Bar
@onready var health_value: Label = \
	$Margin/Content/Stats/StatRow/Controls/Value
	
@onready var intelligence_bar: ProgressBar = \
	$Margin/Content/Stats/StatRow/Controls/Bar
@onready var intelligence_value: Label = \
	$Margin/Content/Stats/StatRow/Controls/Value

@onready var mobility_bar: ProgressBar = \
	$Margin/Content/Stats/StatRow/Controls/Bar
@onready var mobility_value: Label = \
	$Margin/Content/Stats/StatRow/Controls/Value

@onready var endurance_bar: ProgressBar = \
	$Margin/Content/Stats/StatRow/Controls/Bar
@onready var endurance_value: Label = \
	$Margin/Content/Stats/StatRow/Controls/Value

@onready var discipline_bar: ProgressBar = \
	$Margin/Content/Stats/StatRow/Controls/Bar
@onready var discipline_value: Label = \
	$Margin/Content/Stats/StatRow/Controls/Value

@onready var motivation_bar: ProgressBar = \
	$Margin/Content/Stats/StatRow/Controls/Bar
@onready var motivation_value: Label = \
	$Margin/Content/Stats/StatRow/Controls/Value

func _ready() -> void:
	if(selected_role == null):
		push_error("Assign Selected Role in the Inspector.")
		return
	
	player = Player.new(selected_role)
	
	lblPoints.text = "Vous avez : %d points" %player.point
	
	health_bar.value = player.menthal_health
	health_value.text = "%d / %d"%[player.menthal_health, int(health_bar.max_value)]
	
	intelligence_bar.value = player.intelligence
	intelligence_value.text = "%d / %d"%[player.intelligence, int(intelligence_bar.max_value)]
	
	mobility_bar.value = player.mobility
	mobility_value.text = "%d / %d"%[player.mobility, int(mobility_bar.max_value)]
	
	endurance_bar.value = player.endurance
	endurance_value.text = "%d / %d"%[player.endurance, int(endurance_bar.max_value)]
	
	discipline_bar.value = player.discipline
	discipline_value.text = "%d / %d"%[player.discipline, int(discipline_bar.max_value)]
	
	motivation_bar.value = player.motivation
	motivation_value.text = "%d / %d"%[player.motivation, int(motivation_bar.max_value)]
	
	if player.role.portrait != null:
		portrait.texture = player.role.portrait
		
	print("Role: ", player.role.diplay_name)
	print("Mental health: ", player.menthal_health)
	print("Intelligence: ", player.intelligence)
	print("Mobility: ", player.mobility)
	print("Endurance: ", player.endurance)
	print("Discipline: ", player.discipline)
	print("Motivation: ", player.motivation)
	print("Money: ", player.money, "€")
