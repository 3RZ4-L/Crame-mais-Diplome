extends Panel

var Player = load("res://character_creation/Data/out/created_player.tres")


func _ready() -> void:
	%LblReussite.text = "Réussite scolaire: " + str((Player.intelligence + Player.discipline - Player.mental_health) * Player.motivation)
	%LblRessources.text = "Ressources financière : " + str(Player.money)
	%LbLSanteMentale.text = "Santé mentale: " + str(Player.mental_health)

func _process(delta: float) -> void:
	pass
