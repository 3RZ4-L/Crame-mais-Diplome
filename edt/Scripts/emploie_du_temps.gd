extends Control

const CelluleScene = preload("uid://dmpsthcqgyx3l")
const NB_CRENEAUX := 30
const SIESTE_PATH := "res://cards/Data/sieste.tres"
const JOURS := 7

const NOMS_JOURS: Array[String] = ["Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi", "Dimanche"]

# Mise en page, en pixels de base : tout s'adapte tout seul à la taille de la fenêtre
const LARGEUR_HEURES := 50.0
const HAUTEUR_ENTETE := 28.0
const HAUTEUR_NAV := 44.0
const ECART := 4.0


@onready var card_panel: PanelCartes = %Panel
signal replacer(ActionCard)

var edt_data: EDTData = EDTData.new()
@export var semaine_active: int = 0
var jour_actif: int = 0

var _modele: Dictionary = {}
var _colonnes: Array[Panel] = []
var _entetes: Array[Label] = []
var _heures: Array[Label] = []
var _lignes: Array[ColorRect] = []
var _btn_prev: Button
var _btn_next: Button
var _label_jour: Label
var _slot_h: float = 16.0
var _col_w: float = 100.0

func _ready() -> void:
	_modele = _copier_sans_cartes(edt_data.emploie_du_temps[0])
	_construire_decor()
	_construire_navigation()
	card_panel.placer.connect(ajouter_carte)
	card_panel.semaine_changee.connect(_on_semaine_changee)
	ThemeLuxe.theme_change.connect(_reconstruire_decor)
	resized.connect(_mettre_en_page)
	_mettre_en_page()

## Fond, lignes et libellés des heures, colonnes et en-têtes des jours
func _construire_decor() -> void:
	var fond := ColorRect.new()
	fond.color = Palette.actif.fond
	fond.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(fond)
	fond.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	for k in 15:
		var ligne := ColorRect.new()
		ligne.color = Palette.actif.ligne
		ligne.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(ligne)
		_lignes.append(ligne)

		var heure := Label.new()
		heure.text = "%dh00" % (8 + k)
		heure.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		heure.vertical_alignment = VERTICAL_ALIGNMENT_TOP
		heure.add_theme_font_size_override("font_size", 11)
		heure.add_theme_color_override("font_color", Palette.actif.texte)
		add_child(heure)
		_heures.append(heure)

	for j in JOURS:
		var colonne := Panel.new()
		colonne.add_theme_stylebox_override("panel", _style_plein(Palette.actif.colonne))
		colonne.clip_contents = true
		colonne.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(colonne)
		_colonnes.append(colonne)

		var entete := Label.new()
		entete.text = NOMS_JOURS[j].to_upper()
		entete.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		entete.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		entete.add_theme_font_size_override("font_size", 12)
		entete.add_theme_color_override("font_color", Palette.actif.texte)
		entete.add_theme_stylebox_override("normal", _style_plein(Palette.actif.panneau_clair))
		add_child(entete)
		_entetes.append(entete)

## Boutons précédent / suivant et nom du jour, sous la grille
func _construire_navigation() -> void:
	_btn_prev = _creer_bouton_nav("‹")
	_btn_next = _creer_bouton_nav("›")
	_btn_prev.pressed.connect(_on_prev)
	_btn_next.pressed.connect(_on_next)

	_label_jour = Label.new()
	_label_jour.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label_jour.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_label_jour.add_theme_font_size_override("font_size", 16)
	_label_jour.add_theme_color_override("font_color", Palette.actif.texte)
	add_child(_label_jour)

func _creer_bouton_nav(texte: String) -> Button:
	var bouton := Button.new()
	bouton.text = texte
	bouton.add_theme_font_size_override("font_size", 24)
	Palette.appliquer_bouton(bouton)
	add_child(bouton)
	return bouton

func _style_plein(couleur: Color, rayon: int = 4) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = couleur
	style.set_corner_radius_all(rayon)
	return style

func _style_nav(fond: Color, bordure: Color) -> StyleBoxFlat:
	var style := _style_plein(fond, 12)
	style.set_border_width_all(2)
	style.border_color = bordure
	return style

## Calcule toutes les positions à partir de la taille disponible, puis redessine les cours
func _mettre_en_page() -> void:
	if size.x < 300.0 or size.y < 200.0:
		return
	var zone_x := LARGEUR_HEURES
	var zone_y := HAUTEUR_ENTETE
	var zone_w := size.x - zone_x
	var zone_h := size.y - HAUTEUR_ENTETE - HAUTEUR_NAV
	_col_w = (zone_w - ECART * (JOURS - 1)) / JOURS
	_slot_h = zone_h / NB_CRENEAUX

	for j in JOURS:
		var x := zone_x + j * (_col_w + ECART)
		_entetes[j].position = Vector2(x, 0.0)
		_entetes[j].size = Vector2(_col_w, HAUTEUR_ENTETE - ECART)
		_colonnes[j].position = Vector2(x, zone_y)
		_colonnes[j].size = Vector2(_col_w, zone_h)

	for k in _heures.size():
		var y := zone_y + k * 2.0 * _slot_h
		_lignes[k].position = Vector2(zone_x, y)
		_lignes[k].size = Vector2(zone_w, 1.0)
		_heures[k].position = Vector2(0.0, y)
		_heures[k].size = Vector2(LARGEUR_HEURES - 6.0, 2.0 * _slot_h)

	var y_nav := zone_y + zone_h + 4.0
	var milieu := size.x / 2.0
	_btn_prev.position = Vector2(milieu - 150.0, y_nav)
	_btn_prev.size = Vector2(54.0, HAUTEUR_NAV - 8.0)
	_label_jour.position = Vector2(milieu - 90.0, y_nav)
	_label_jour.size = Vector2(180.0, HAUTEUR_NAV - 8.0)
	_btn_next.position = Vector2(milieu + 96.0, y_nav)
	_btn_next.size = Vector2(54.0, HAUTEUR_NAV - 8.0)

	_remplir_tous_les_jours()

func _remplir_tous_les_jours() -> void:
	var semaine: Dictionary = edt_data.emploie_du_temps[semaine_active]
	for jour in JOURS:
		remplir_jour(jour, semaine.get(jour, []))
	afficher_jour(jour_actif)

## Place chaque cours / carte à la hauteur exacte de son créneau
func remplir_jour(jour: int, cours_du_jour: Array) -> void:
	var colonne: Panel = _colonnes[jour]
	for enfant in colonne.get_children():
		colonne.remove_child(enfant)
		enfant.queue_free()

	var taille: int = int(clampf(_slot_h * 0.62, 9.0, 14.0))
	for c in cours_du_jour:
		var cellule = CelluleScene.instantiate()
		colonne.add_child(cellule)
		cellule.position = Vector2(1.0, c["debut"] * _slot_h + 1.0)
		cellule.size = Vector2(_col_w - 2.0, c["duree"] * _slot_h - 2.0)
		if c["type"] == 0:
			cellule.setup_cours(c["nom"], taille)
		else:
			cellule.setup_carte(c["action"], taille)

func afficher_jour(jour: int) -> void:
	jour_actif = clampi(jour, 0, JOURS - 1)
	for j in JOURS:
		var alpha := 1.0 if j == jour_actif else 0.45
		_colonnes[j].modulate = Color(1, 1, 1, alpha)
		_entetes[j].modulate = Color(1, 1, 1, alpha)
	_label_jour.text = "%s · semaine %d" % [NOMS_JOURS[jour_actif], semaine_active + 1]

## Premier créneau libre pouvant accueillir "duree" créneaux, entre "debut" et "fin" (exclu)
func _trouver_creneau_libre(cours: Array, debut: int, fin: int, duree: int) -> int:
	var occupe := PackedByteArray()
	occupe.resize(NB_CRENEAUX)
	for c in cours:
		for i in range(c["debut"], c["debut"] + c["duree"]):
			if i >= 0 and i < NB_CRENEAUX:
				occupe[i] = 1
	var consecutif := 0
	for i in range(maxi(debut, 0), mini(fin, NB_CRENEAUX)):
		if occupe[i] == 0:
			consecutif += 1
			if consecutif >= duree:
				return i - duree + 1
		else:
			consecutif = 0
	return -1

func ajouter_carte(action: ActionCard) -> void:
	var semaine: Dictionary = edt_data.emploie_du_temps[semaine_active]
	var cours_du_jour: Array = semaine.get(jour_actif, [])

	if not action.is_allowed_on_day(jour_actif):
		_refuser(action, "« %s » : seulement %s." % [action.title, action.format_days()])
		return

	var debut_libre := _trouver_creneau_libre(cours_du_jour, action.beginnig, action.end_limit, action.duration_hours)
	if debut_libre == -1:
		_refuser(action, "Pas de place pour « %s » (%s) ce jour-là." % [action.title, action.format_window()])
		return

	var nouvelle_entree := {
		"debut": debut_libre,
		"duree": action.duration_hours,
		"nom": action.title,
		"type": 1,
		"action": action
	}
	if not _garde_place_pour_obligatoires(nouvelle_entree):
		_refuser(action, "Garde de la place pour une carte obligatoire.")
		return

	cours_du_jour.append(nouvelle_entree)
	semaine[jour_actif] = cours_du_jour
	remplir_jour(jour_actif, cours_du_jour)
	afficher_jour(jour_actif)
	card_panel.valider_placement(action)
	if action.name_effect == "nuit_blanche" || action.name_effect == "job_weekday":
		_planifier_sieste()

func _refuser(action: ActionCard, message: String) -> void:
	print(message)
	card_panel.afficher_message(message)
	replacer.emit(action)

## Évite de bloquer la partie : après "candidate", chaque obligatoire en attente
## doit encore pouvoir se placer sur au moins un jour autorisé
func _garde_place_pour_obligatoires(candidate: Dictionary) -> bool:
	var semaine: Dictionary = edt_data.emploie_du_temps[semaine_active]
	for obligatoire in card_panel.manager.get_pending_mandatory_cards():
		if obligatoire == candidate["action"]:
			continue
		var trouve := false
		for jour in JOURS:
			if not obligatoire.is_allowed_on_day(jour):
				continue
			var base: Array = semaine.get(jour, [])
			var cours: Array = base.duplicate()
			if jour == jour_actif:
				cours.append(candidate)
			if _trouver_creneau_libre(cours, obligatoire.beginnig, obligatoire.end_limit, obligatoire.duration_hours) != -1:
				trouve = true
				break
		if not trouve:
			return false
	return true

## Le lendemain commence par une Sieste qui prend la place des cours du matin
func _planifier_sieste() -> void:
	if jour_actif >= 6:
		print("Pas de lendemain dans la semaine : pas de sieste.")
		return
	var sieste: ActionCard = load(SIESTE_PATH)
	var semaine: Dictionary = edt_data.emploie_du_temps[semaine_active]
	var lendemain: int = jour_actif + 1
	var cours: Array = semaine.get(lendemain, [])
	var sans_cours: Array = cours.filter(func(c): return not (c["type"] == 0 and c["debut"] < sieste.end_limit))
	var debut: int = _trouver_creneau_libre(sans_cours, sieste.beginnig, sieste.end_limit, sieste.duration_hours)
	if debut == -1:
		card_panel.afficher_message("Pas de sieste : ta matinée de demain est déjà prise.")
		return
	sans_cours.append({"debut": debut, "duree": sieste.duration_hours, "nom": sieste.title, "type": 1, "action": sieste})
	semaine[lendemain] = sans_cours
	remplir_jour(lendemain, sans_cours)
	card_panel.valider_placement(sieste)
	card_panel.afficher_message("Demain matin, tu récupères en dormant.")

## Appelé quand le joueur valide la semaine (numero = 1 à 5, l'EDT compte à partir de 0)
func _on_semaine_changee(numero: int) -> void:
	semaine_active = numero - 1
	if not edt_data.emploie_du_temps.has(semaine_active):
		edt_data.emploie_du_temps[semaine_active] = _creer_semaine_vierge()
	_remplir_tous_les_jours()

## Nouvelle semaine = copie du modèle de départ (cours de la semaine 0), sans les cartes
func _creer_semaine_vierge() -> Dictionary:
	return _copier_sans_cartes(_modele)

func _copier_sans_cartes(source: Dictionary) -> Dictionary:
	var copie: Dictionary = {}
	for jour in source:
		var cours: Array = []
		for c in source[jour]:
			if c["type"] == 0:
				cours.append(c.duplicate())
		copie[jour] = cours
	return copie

func _on_prev() -> void:
	afficher_jour(jour_actif - 1)

func _on_next() -> void:
	afficher_jour(jour_actif + 1)

## Changement de thème : on reconstruit le décor avec les nouvelles couleurs
func _reconstruire_decor() -> void:
	for enfant in get_children():
		remove_child(enfant)
		enfant.queue_free()
	_colonnes.clear()
	_entetes.clear()
	_heures.clear()
	_lignes.clear()
	_construire_decor()
	_construire_navigation()
	_mettre_en_page()
