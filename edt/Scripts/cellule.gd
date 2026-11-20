extends Panel

@onready var _titre: Label = $Titre

var action_card: ActionCard

## Cellule d'un cours (ou de la pause du midi si le nom est vide)
func setup_cours(nom: String, taille: int) -> void:
	var t := Palette.actif
	var texte := nom.strip_edges()
	if texte == "":
		_appliquer(Palette.style(t.pause, Palette.TRANSPARENT, 4, 0), t.texte_doux, "Pause", taille)
	else:
		_appliquer(Palette.style(t.cours, t.dore_fonce, 4, 1), t.texte, texte, taille)

## Cellule d'une carte posée : titre + effets sur une ligne
func setup_carte(card: ActionCard, taille: int) -> void:
	action_card = card
	var texte := card.title + "\n" + card.format_effects().replace("\n", " · ")
	_appliquer(Palette.style_carte(Palette.couleur_carte(card), card.is_mandatory), Palette.actif.texte, texte, taille)

func _appliquer(style: StyleBoxFlat, couleur_texte: Color, texte: String, taille: int) -> void:
	add_theme_stylebox_override("panel", style)
	_titre.text = texte
	_titre.add_theme_color_override("font_color", couleur_texte)
	_titre.add_theme_font_size_override("font_size", taille)
