extends Control

@export var next_scene: PackedScene
@export var settings_sound: AudioStream

@onready var start_button: Button = $Margin/Layout/Center/Menu/Startbutton
@onready var settings_button: Button = $Margin/Layout/Center/Menu/SettingsButton
@onready var exit_button: Button = $Margin/Layout/Center/Menu/ExitButton
@onready var sound_button: Button = $Margin/Layout/TopBar/SoundButton

@onready var settings_dialog: AcceptDialog = $Margin/SettingsDialog
@onready var volume_slider: HSlider = \
$Margin/SettingsDialog/SettingsContent/VolumeSlider

@onready var _master_bus: int = AudioServer.get_bus_index(&"Master")

func _ready()->void:
	AudioServer.set_bus_volume_linear(_master_bus, 0.5)
	
	start_button.pressed.connect(_on_start_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	sound_button.pressed.connect(_on_sound_pressed)
	volume_slider.value_changed.connect(_on_volume_changed)
	
	_refresh_sound_button()
	start_button.grab_focus()
	
func _on_start_pressed()->void:
	if next_scene == null:
		push_warning("Asign Next Scene in the MainMenu Inspector")
		return
	
	SoundFX.play_effect()
	
	var error := get_tree().change_scene_to_packed(next_scene)
	if error != OK:
		push_error("Unable to open the next scene : %s" %error)
		
func _on_settings_pressed()->void:
	SoundFX.play_effect(settings_sound)
	var volume := AudioServer.get_bus_volume_linear(_master_bus)
	volume_slider.set_value_no_signal(volume*100.0)
	settings_dialog.popup_centered(Vector2i(420, 180))
	
func _on_sound_pressed()->void:
	var muted := not AudioServer.is_bus_mute(_master_bus)
	AudioServer.set_bus_mute(_master_bus, muted)
	_refresh_sound_button()
	
func _refresh_sound_button()->void:
	var muted:= AudioServer.is_bus_mute(_master_bus)
	sound_button.text = "Son : coupé" if muted else "Son : activé"
	
func _on_volume_changed(value: float)->void:
	AudioServer.set_bus_volume_linear(_master_bus, value/100.0)
	
func _on_exit_pressed()->void:
	get_tree().quit()
