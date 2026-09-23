class_name StatRow
extends VBoxContainer

signal change_requested(stat_id: StringName, amoun: int)

var stat_id :StringName

@onready var stat_name : Label = $StatName
@onready var bar: ProgressBar = $Controls/Bar
@onready var value_label: Label = $Controls/Value

@onready var decrease_button: Button = \
	$Controls/DecreaseSlot/DecreaseButton
@onready var increase_button: Button = \
	$Controls/IncreaseSlot/IncreaseButton

func _ready()->void:
	decrease_button.pressed.connect(_request_change.bind(-1))
	increase_button.pressed.connect(_request_change.bind(1))

## sets which stat the row presents
func setup(id: StringName, title : String)->void:
	stat_id= id
	stat_name.text = title

## updates UI after changes
func update_view(value : int, minn: int, maxx: int,points: int, editable : bool = true)->void:
	bar.min_value = 0
	bar.max_value = maxx
	bar.value = value
	
	value_label.text = "%d / %d" % [value, maxx]
	
	decrease_button.visible = editable and value > minn
	increase_button.visible = editable and value < maxx
	
	increase_button.disabled = points <= 0

func _request_change(amount: int)->void:
	change_requested.emit(stat_id, amount)
