extends Panel

const player: Player = preload("res://character_creation/Data/out/created_player.tres")

const NB_ETOILES := 5

@onready var _etoiles_sante: Label = %EtoilesSante
@onready var _etoiles_intelligence: Label = %EtoilesIntelligence
@onready var _etoiles_motivation: Label = %EtoilesMotivation
@onready var _etoiles_discipline: Label = %EtoilesDiscipline
@onready var _etoiles_endurance: Label = %EtoilesEndurance
@onready var _argent: Label = %Argent

func _ready() -> void:
	if player == null:
		push_warning("infos_perso : player est null, fiche vide.")
		return

	_etoiles_sante.text = _etoiles(player.mental_health, 10)
	_etoiles_intelligence.text = _etoiles(player.intelligence, 10)
	_etoiles_motivation.text = _etoiles(player.motivation, 10)
	_etoiles_discipline.text = _etoiles(player.discipline, 10)
	_etoiles_endurance.text = _etoiles(player.endurance, 10)
	_argent.text = "%d €" % player.money

func _etoiles(valeur: int, max_valeur: int) -> String:
	if max_valeur <= 0:
		return "☆".repeat(NB_ETOILES)
	var demis := clampi(roundi(float(valeur) / float(max_valeur) * NB_ETOILES * 2.0), 0, NB_ETOILES * 2)
	var pleines := demis / 2
	var demi := demis % 2
	return "★".repeat(pleines) + ("⯪" if demi == 1 else "") + "☆".repeat(NB_ETOILES - pleines - demi)
