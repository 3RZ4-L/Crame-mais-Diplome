extends Panel

const _player: Player = preload("res://character_creation/Data/out/created_player.tres")

@onready var _portrait: TextureRect = %Portrait
@onready var _popup: Panel = %InfosPopup

func _ready() -> void:
	if _player == null:
		push_warning("panel_infos : player est null, infos vides.")
		return

	%LblReussite.text = "Réussite scolaire: " + str(_reussite())
	%LblRessources.text = "Ressources financière : " + str(_player.money)
	%LblSanteMentale.text = "Santé mentale: " + str(_player.mental_health)

	_portrait.mouse_entered.connect(func(): _popup.visible = true)
	_portrait.mouse_exited.connect(func(): _popup.visible = false)

func _reussite() -> int:
	return (_player.intelligence + _player.discipline - _player.mental_health) * _player.motivation
