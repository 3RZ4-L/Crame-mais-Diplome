extends Panel

@onready var _portrait: TextureRect = %Portrait
@onready var _popup: Panel = get_node("/root/InterfaceEDT/InfosPerso") 


func _ready() -> void:
	_portrait.mouse_entered.connect(func(): _popup.visible = true)
	_portrait.mouse_exited.connect(func(): _popup.visible = false)

## Met à jour la barre du haut et la fiche en étoiles
## (le signal joueur_modifie du panel de cartes est relié à afficher() dans InterfaceEDT.tscn)
func afficher(joueur: Player) -> void:
	var resultat: Dictionary = GameResult.dernier_resultat
	%LblScore.text = "Score : " + str(resultat.get("score", 0))
	%LblRessources.text = "Ressources financière : " + str(joueur.money)
	%LblSanteMentale.text = "Santé mentale: " + str(joueur.mental_health)
	_popup.afficher(joueur)

func _reussite(joueur: Player) -> int:
	return (joueur.intelligence + joueur.discipline - joueur.mental_health) * joueur.motivation
