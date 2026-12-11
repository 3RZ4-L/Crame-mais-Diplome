extends Panel

@onready var _portrait: TextureRect = %Portrait
@onready var _popup: Panel = %InfosPerso 

func _ready() -> void:
	if _portrait and _popup:
		_portrait.mouse_entered.connect(func(): _popup.visible = true)
		_portrait.mouse_exited.connect(func(): _popup.visible = false)

func afficher(joueur: Player) -> void:
	if joueur == null:
		return
	GameResult.evaluer(joueur)
	var score = GameResult.dernier_resultat.get("score", 0)
	%LblRessources.text = "Ressources financièrs : " + str(joueur.money) 
	%LblScore.text = "Score : " + str(score)
	%LblSanteMentale.text = "Santé mentale: " + str(joueur.mental_health)
	
	if _popup and _popup.has_method("afficher"):
		_popup.afficher(joueur)
