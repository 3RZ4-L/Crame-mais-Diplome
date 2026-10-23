extends Sprite2D
const CelluleScene = preload("uid://dmpsthcqgyx3l")
const NB_CRENEAUX := 30

var edt_data: EDTData = EDTData.new()
@export var semaine_active: int = 1
@onready var vbox_jours: Array[VBoxContainer] = [
	get_node("Control/Lundi"),
	get_node("Control/Mardi"),
	get_node("Control/Mercredi"),
	get_node("Control/Jeudi"),
	get_node("Control/Vendredi"),
	get_node("Control/Samedi"),
	get_node("Control/Dimanche")
]
var jour_actif: int = 0

@onready var btn_prev: Button = $Control/BtnPrev
@onready var btn_next: Button = $Control/BtnNext

func _ready() -> void:
	var semaine: Dictionary = edt_data.get("semaine%d" % semaine_active)
	for jour in range(7):
		remplir_jour(jour, semaine.get(jour, []))
	afficher_jour(jour_actif)
	btn_prev.pressed.connect(_on_prev)
	btn_next.pressed.connect(_on_next)

func remplir_jour(jour: int, cours_du_jour: Array) -> void:
	var vbox := vbox_jours[jour]

	for enfant in vbox.get_children():
		enfant.queue_free()

	var creneau_courant := 0
	for c in cours_du_jour:
		var trou: int = c["debut"] - creneau_courant
		if trou > 0:
			var spacer := CelluleScene.instantiate()
			vbox.add_child(spacer)
			spacer.setup_spacer(trou, creneau_courant)
			spacer.coordonnees = Vector2i(jour, creneau_courant)
			spacer.cellule_cliquee.connect(_on_cellule_cliquee)

		var cellule := CelluleScene.instantiate()
		vbox.add_child(cellule)
		cellule.setup(c["nom"], c["duree"])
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

func _set_mouse_filter_recursif(node: Node, actif: bool) -> void:
	if node is Control:
		node.mouse_filter = Control.MOUSE_FILTER_STOP if actif else Control.MOUSE_FILTER_IGNORE
	for enfant in node.get_children():
		_set_mouse_filter_recursif(enfant, actif)

func _on_prev() -> void:
	if jour_actif > 0:
		btn_prev.position.x -=  250
		btn_next.position.x -=  250
		afficher_jour(jour_actif - 1)

func _on_next() -> void:
	if jour_actif < 6:
		btn_prev.position.x +=  250
		btn_next.position.x +=  250
		afficher_jour(jour_actif + 1)

func _on_cellule_cliquee(coords: Vector2i) -> void:
	if coords.x != jour_actif:
		return
	print("clic : jour=%d créneau=%d" % [coords.x, coords.y])
