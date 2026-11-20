class_name Palette
extends RefCounted

## Accès aux couleurs du jeu. Elles viennent d'une ressource ThemeCouleurs
## (ui/themes/clair.tres ou sombre.tres), choisie par l'autoload ThemeLuxe.
## Dans un script : Palette.actif.texte, Palette.actif.fond, ...

const TRANSPARENT := Color(0, 0, 0, 0)

static var actif: ThemeCouleurs = preload("res://ui/themes/clair.tres")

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
	var t := actif
	var s := style(couleur, t.dore if obligatoire else t.dore_fonce, 8, 2 if obligatoire else 1)
	if ombre:
		s.shadow_color = t.ombre
		s.shadow_size = 4
		s.shadow_offset = Vector2(0, 2)
	return s

static func _styles_bouton() -> Dictionary:
	var t := actif
	return {
		"normal": style(t.bouton_fond, t.dore, 10, 2),
		"hover": style(t.bouton_survol, t.dore, 10, 2),
		"pressed": style(t.bouton_appui, t.dore_fonce, 10, 2),
		"disabled": style(t.bouton_desactive, t.dore_fonce, 10, 1),
		"focus": StyleBoxEmpty.new(),
	}

static func _couleurs_bouton() -> Dictionary:
	var t := actif
	return {
		"font_color": t.texte,
		"font_hover_color": t.bouton_texte_survol,
		"font_pressed_color": t.bouton_texte_survol,
		"font_disabled_color": t.texte_doux,
		"font_focus_color": t.texte,
	}

## Pour les boutons dont la scène force son propre style (remplace ces styles)
static func appliquer_bouton(bouton: Button) -> void:
	bouton.flat = false
	var styles := _styles_bouton()
	for nom in styles:
		bouton.add_theme_stylebox_override(nom, styles[nom])
	var couleurs := _couleurs_bouton()
	for nom in couleurs:
		bouton.add_theme_color_override(nom, couleurs[nom])

## Couleur d'une carte selon la stat qu'elle fait le plus gagner
static func couleur_carte(card: ActionCard) -> Color:
	var t := actif
	if card.is_mandatory:
		return t.carte_obligatoire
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
			return t.carte_sante
		&"intelligence":
			return t.carte_intelligence
		&"motivation":
			return t.carte_motivation
		&"money":
			return t.carte_argent
		&"endurance":
			return t.carte_endurance
		&"mobility":
			return t.carte_mobilite
		&"discipline":
			return t.carte_discipline
	return t.carte_defaut

## Thème global : panneaux, boutons, textes, jauges, barres de défilement, menus déroulants
static func creer_theme() -> Theme:
	var t := actif
	var theme := Theme.new()
	theme.default_font_size = 14

	theme.set_stylebox("panel", "Panel", style(t.panneau, t.dore_fonce, 10, 1))
	theme.set_stylebox("panel", "PanelContainer", style(t.panneau, t.dore_fonce, 10, 1))
	theme.set_color("font_color", "Label", t.texte)

	for type_bouton in ["Button", "OptionButton"]:
		var styles := _styles_bouton()
		for nom in styles:
			theme.set_stylebox(nom, type_bouton, styles[nom])
		var couleurs := _couleurs_bouton()
		for nom in couleurs:
			theme.set_color(nom, type_bouton, couleurs[nom])

	theme.set_stylebox("panel", "PopupMenu", style(t.panneau, t.dore_fonce, 6, 1))
	theme.set_stylebox("hover", "PopupMenu", style(t.panneau_clair, TRANSPARENT, 4, 0))
	theme.set_color("font_color", "PopupMenu", t.texte)
	theme.set_color("font_hover_color", "PopupMenu", t.dore_texte)

	theme.set_stylebox("background", "ProgressBar", style(t.panneau_clair, t.dore_fonce, 6, 1))
	theme.set_stylebox("fill", "ProgressBar", style(t.dore, t.dore_fonce, 6, 1))

	theme.set_stylebox("scroll", "VScrollBar", style(t.panneau_clair, TRANSPARENT, 4, 0))
	theme.set_stylebox("grabber", "VScrollBar", style(t.dore_clair, TRANSPARENT, 4, 0))
	theme.set_stylebox("grabber_highlight", "VScrollBar", style(t.dore, TRANSPARENT, 4, 0))
	theme.set_stylebox("grabber_pressed", "VScrollBar", style(t.dore_fonce, TRANSPARENT, 4, 0))
	return theme
