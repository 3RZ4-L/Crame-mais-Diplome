class_name Palette
extends RefCounted

## Couleurs du jeu : tout vient d'un seul fichier, Design/themes/theme_commun.tres
## Le thème s'applique à tout le jeu (Réglages du projet -> GUI -> Thème).
## Les couleurs propres au jeu (cartes, grille...) sont dans son type "Jeu".
## Dans un script : Palette.c(&"texte"), Palette.c(&"fond"), ...

const THEME_COMMUN: Theme = preload("res://Design/themes/theme_commun.tres")
const TRANSPARENT := Color(0, 0, 0, 0)

static func c(nom: StringName) -> Color:
	return THEME_COMMUN.get_color(nom, &"Jeu")

## Fond plein avec coins arrondis et liseré optionnel
static func style(fond: Color, bordure: Color = TRANSPARENT, rayon: int = 6, epaisseur: int = 0) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = fond
	s.set_corner_radius_all(rayon)
	if epaisseur > 0:
		s.set_border_width_all(epaisseur)
		s.border_color = bordure
	return s

## Style d'une carte : liseré doré (plus marqué si obligatoire), ombre optionnelle
static func style_carte(couleur: Color, obligatoire: bool = false, ombre: bool = false) -> StyleBoxFlat:
	var s := style(couleur, c(&"dore") if obligatoire else c(&"dore_fonce"), 8, 2 if obligatoire else 1)
	if ombre:
		s.shadow_color = c(&"ombre")
		s.shadow_size = 4
		s.shadow_offset = Vector2(0, 2)
	return s

## Retire les styles de bouton écrits dans une scène, pour utiliser ceux du thème commun
static func utiliser_theme_commun(bouton: Button) -> void:
	bouton.flat = false
	for nom in ["normal", "hover", "pressed", "disabled"]:
		bouton.remove_theme_stylebox_override(nom)
	for nom in ["font_color", "font_hover_color", "font_pressed_color", "font_disabled_color"]:
		bouton.remove_theme_color_override(nom)

## Couleur d'une carte selon la stat qu'elle fait le plus gagner
static func couleur_carte(card: ActionCard) -> Color:
	if card.is_mandatory:
		return c(&"carte_obligatoire")
	var effets := card.get_effects()
	var stat_id: StringName = &""
	var meilleur: int = 0
	for cle in effets:
		var valeur: int = effets[cle]
		if valeur > meilleur:
			meilleur = valeur
			stat_id = cle
	match stat_id:
		&"mental_health":
			return c(&"carte_sante")
		&"intelligence":
			return c(&"carte_intelligence")
		&"motivation":
			return c(&"carte_motivation")
		&"money":
			return c(&"carte_argent")
		&"endurance":
			return c(&"carte_endurance")
		&"mobility":
			return c(&"carte_mobilite")
		&"discipline":
			return c(&"carte_discipline")
	return c(&"carte_defaut")
