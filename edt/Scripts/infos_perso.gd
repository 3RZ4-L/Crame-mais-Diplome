extends Panel

const NB_ETOILES := 5

@onready var _etoiles_sante: Label = %EtoilesSante
@onready var _etoiles_intelligence: Label = %EtoilesIntelligence
@onready var _etoiles_motivation: Label = %EtoilesMotivation
@onready var _etoiles_discipline: Label = %EtoilesDiscipline
@onready var _etoiles_endurance: Label = %EtoilesEndurance
@onready var _argent: Label = %Argent

## Met à jour la fiche (appelé par la barre d'infos à chaque changement du joueur)
func afficher(joueur: Player) -> void:
	_etoiles_sante.text = _etoiles(joueur.mental_health, 10)
	_etoiles_intelligence.text = _etoiles(joueur.intelligence, 10)
	_etoiles_motivation.text = _etoiles(joueur.motivation, 10)
	_etoiles_discipline.text = _etoiles(joueur.discipline, 10)
	_etoiles_endurance.text = _etoiles(joueur.endurance, 10)
	_argent.text = "%d €" % joueur.money

func _etoiles(valeur: int, max_valeur: int) -> String:
	if max_valeur <= 0:
		return "☆".repeat(NB_ETOILES)
	var demis := clampi(roundi(float(valeur) / float(max_valeur) * NB_ETOILES * 2.0), 0, NB_ETOILES * 2)
	var pleines := demis / 2
	var demi := demis % 2
	return "★".repeat(pleines) + ("⯪" if demi == 1 else "") + "☆".repeat(NB_ETOILES - pleines - demi)
