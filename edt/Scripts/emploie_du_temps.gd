extends Sprite2D
const CelluleScene = preload("uid://dmpsthcqgyx3l")
const NB_CRENEAUX := 30
const SIESTE_PATH := "res://cards/Data/sieste.tres"

@onready var card_panel: PanelCartes = %Panel
signal replacer(ActionCard)

var edt_data: EDTData = EDTData.new()
@export var semaine_active: int = 0
@onready var vbox_jours: Array[VBoxContainer] = [
	%Lundi,
	%Mardi,
	%Mercredi,
	%Jeudi,
	%Vendredi,
	%Samedi,
	%Dimanche
]
var jour_actif: int = 0

@onready var btn_prev: Button = %BtnPrev
@onready var btn_next: Button = %BtnNext

func _ready() -> void:
	var semaine: Dictionary = edt_data.emploie_du_temps[semaine_active]
	for jour in range(7):
		remplir_jour(jour, semaine.get(jour, []))
	afficher_jour(jour_actif)
	btn_prev.pressed.connect(_on_prev)
	btn_next.pressed.connect(_on_next)
	card_panel.placer.connect(ajouter_carte)
	card_panel.semaine_changee.connect(_on_semaine_changee)

func remplir_jour(jour: int, cours_du_jour: Array) -> void:
	var vbox := vbox_jours[jour]

	for enfant in vbox.get_children():
		enfant.queue_free()

	var cours_tries := cours_du_jour.duplicate()
	cours_tries.sort_custom(func(a, b): return a["debut"] < b["debut"])

	var creneau_courant := 0
	for c in cours_tries:
		var trou: int = c["debut"] - creneau_courant
		if trou > 0:
			var spacer := CelluleScene.instantiate()
			vbox.add_child(spacer)
			spacer.setup_spacer(trou, creneau_courant)
			spacer.coordonnees = Vector2i(jour, creneau_courant)
			spacer.cellule_cliquee.connect(_on_cellule_cliquee)

		var cellule := CelluleScene.instantiate()
		vbox.add_child(cellule)
		if c["type"] == 0:
			cellule.setup(c["nom"], c["duree"])
		else:
			cellule.setup_from_card(c["action"])
		cellule.coordonnees = Vector2i(jour, c["debut"])
		cellule.cellule_cliquee.connect(_on_cellule_cliquee)

		creneau_courant = c["debut"] + c["duree"]

	var trou_fin := NB_CRENEAUX - creneau_courant
	if trou_fin > 0:
		var spacer := CelluleScene.instantiate()
		vbox.add_child(spacer)
		spacer.setup_spacer(trou_fin, creneau_courant)
		spacer.coordonnees = Vector2i(jour, creneau_courant)
		spacer.cellule_cliquee.connect(_on_cellule_cliquee)

func afficher_jour(jour: int) -> void:
	jour_actif = clampi(jour, 0, 6)

	for j in range(7):
		var actif := (j == jour_actif)
		vbox_jours[j].modulate = Color(1, 1, 1, 1) if actif else Color(1, 1, 1, 0.5)
		_set_mouse_filter_recursif(vbox_jours[j], actif)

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
	if action.name_effect == "nuit_blanche":
		_planifier_sieste()

func _refuser(action: ActionCard, message: String) -> void:
	print(message)
	card_panel.afficher_message(message)
	replacer.emit(action)

## Évite de bloquer la partie : après avoir posé "candidate", chaque carte obligatoire
## en attente doit encore pouvoir se placer sur au moins un jour autorisé
func _garde_place_pour_obligatoires(candidate: Dictionary) -> bool:
	var semaine: Dictionary = edt_data.emploie_du_temps[semaine_active]
	for obligatoire in card_panel.manager.get_pending_mandatory_cards():
		if obligatoire == candidate["action"]:
			continue
		var trouve := false
		for jour in range(7):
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

## Après une Nuit blanche, le lendemain commence par une Sieste (8h-12h)
## qui prend la place des cours du matin (mais pas des cartes déjà posées)
func _planifier_sieste() -> void:
	if jour_actif >= 6:
		print("Nuit blanche un dimanche : pas de sieste cette semaine.")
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
	sans_cours.append({
		"debut": debut,
		"duree": sieste.duration_hours,
		"nom": sieste.title,
		"type": 1,
		"action": sieste
	})
	semaine[lendemain] = sans_cours
	remplir_jour(lendemain, sans_cours)
	card_panel.valider_placement(sieste)
	card_panel.afficher_message("Nuit blanche : demain matin, tu récupères en dormant.")

## Appelé quand le joueur valide la semaine (numero = 1 à 5, l'EDT compte à partir de 0)
func _on_semaine_changee(numero: int) -> void:
	semaine_active = numero - 1
	if not edt_data.emploie_du_temps.has(semaine_active):
		edt_data.emploie_du_temps[semaine_active] = _creer_semaine_vierge()
	var semaine: Dictionary = edt_data.emploie_du_temps[semaine_active]
	for jour in range(7):
		remplir_jour(jour, semaine.get(jour, []))
	afficher_jour(jour_actif)

## Provisoire : nouvelle semaine = cours de la semaine 0, sans les cartes posées
func _creer_semaine_vierge() -> Dictionary:
	var modele: Dictionary = edt_data.emploie_du_temps[0]
	var vierge: Dictionary = {}
	for jour in modele:
		var cours: Array = []
		for c in modele[jour]:
			if c["type"] == 0:
				cours.append(c.duplicate())
		vierge[jour] = cours
	return vierge

func _set_mouse_filter_recursif(node: Node, actif: bool) -> void:
	if node is Control:
		node.mouse_filter = Control.MOUSE_FILTER_STOP if actif else Control.MOUSE_FILTER_IGNORE
	for enfant in node.get_children():
		_set_mouse_filter_recursif(enfant, actif)

func _on_prev() -> void:
	if jour_actif > 0:
		btn_prev.position.x -= 250
		btn_next.position.x -= 250
		afficher_jour(jour_actif - 1)

func _on_next() -> void:
	if jour_actif < 6:
		btn_prev.position.x += 250
		btn_next.position.x += 250
		afficher_jour(jour_actif + 1)

func _on_cellule_cliquee(coords: Vector2i) -> void:
	if coords.x != jour_actif:
		return
	print("clic : jour=%d créneau=%d" % [coords.x, coords.y])
