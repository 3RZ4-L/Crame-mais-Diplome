class_name BoutonTheme
extends Button

## Bouton jour / nuit : change le thème de tout le jeu (le choix est mémorisé)

func _ready() -> void:
	focus_mode = Control.FOCUS_NONE
	pressed.connect(_on_pressed)
	ThemeLuxe.theme_change.connect(_maj_texte)
	_maj_texte()

func _on_pressed() -> void:
	ThemeLuxe.basculer()

func _maj_texte() -> void:
	text = "Mode jour" if ThemeLuxe.est_sombre() else "Mode nuit"
