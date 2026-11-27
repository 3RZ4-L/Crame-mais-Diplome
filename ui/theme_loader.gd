extends Node

## Autoload : applique le thème choisi (jour ou nuit) à tout le jeu et mémorise le choix

signal theme_change

const CHEMIN_REGLAGES := "user://reglages.cfg"
const THEMES := {
	"clair": "res://ui/themes/clair.tres",
	"sombre": "res://ui/themes/sombre.tres",
}

var mode: String = "clair"

func _ready() -> void:
	mode = _lire_mode()
	_appliquer()
	get_tree().node_added.connect(_on_node_added)

## Passe de jour à nuit (et inversement), mémorise le choix et prévient tout le monde
func basculer() -> void:
	mode = "sombre" if mode == "clair" else "clair"
	_ecrire_mode()
	_appliquer()
	theme_change.emit()

func est_sombre() -> bool:
	return mode == "sombre"

func _appliquer() -> void:
	Palette.actif = load(THEMES[mode]) as ThemeCouleurs
	get_window().theme = Palette.creer_theme()
	RenderingServer.set_default_clear_color(Palette.actif.fond)

func _lire_mode() -> String:
	var cfg := ConfigFile.new()
	if cfg.load(CHEMIN_REGLAGES) == OK:
		var valeur: String = str(cfg.get_value("affichage", "mode", "clair"))
		if THEMES.has(valeur):
			return valeur
	return "clair"

func _ecrire_mode() -> void:
	var cfg := ConfigFile.new()
	cfg.load(CHEMIN_REGLAGES)
	cfg.set_value("affichage", "mode", mode)
	cfg.save(CHEMIN_REGLAGES)

## Un fond "BackGround" écrit en dur dans une scène prend la couleur du thème choisi,
## sauf si l'écran a son propre thème (ex : theme_commun.tres de la création de perso)
func _on_node_added(node: Node) -> void:
	var fond := node as ColorRect
	if fond == null or fond.name != &"BackGround":
		return
	if fond.theme != null:
		return
	var parent := fond.get_parent() as Control
	if parent != null and parent.theme != null:
		return
	fond.color = Palette.actif.fond
