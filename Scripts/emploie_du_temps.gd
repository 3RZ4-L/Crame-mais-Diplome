extends Sprite2D
const CelluleScene = preload("uid://dmpsthcqgyx3l")
const NB_CRENEAUX := 31

var edt_data: EDTData = EDTData.new()
@export var semaine_active: int = 1

@onready var vbox_jours: Array[VBoxContainer] = [
	$/root/Grille/Control/Lundi, $/root/Grille/Control/Mardi, $/root/Grille/Control/Mercredi, 
	$/root/Grille/Control/Jeudi, $/root/Grille/Control/Vendredi, $/root/Grille/Control/Samedi, 
	$/root/Grille/Control/Dimanche
]

func _ready() -> void:
	var semaine: Dictionary = edt_data.get("semaine%d" % semaine_active)
	for jour in range(7):
		remplir_jour(jour, semaine.get(jour, []))

func remplir_jour(jour: int, cours_du_jour: Array) -> void:
	var vbox := vbox_jours[jour]

	for enfant in vbox.get_children():
		enfant.queue_free()

	var creneau_courant := 0
	for c in cours_du_jour:
		var trou: int = c["debut"] - creneau_courant
		if trou > 0:
			var spacer := CelluleScene.instantiate()
			vbox.add_child(spacer)                       # ← avant
			spacer.setup_spacer(trou, creneau_courant)                    # ← après
			spacer.coordonnees = Vector2i(jour, creneau_courant)
			spacer.cellule_cliquee.connect(_on_cellule_cliquee)

		var cellule := CelluleScene.instantiate()
		vbox.add_child(cellule)                          # ← avant
		cellule.setup(c["nom"], c["duree"])              # ← après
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

func _ajouter_spacer(spacer: Control, vbox: VBoxContainer, duree: int) -> void:
	vbox.add_child(spacer)
	spacer.setup_spacer(duree)
	spacer.cellule_cliquee.connect(_on_cellule_cliquee)

func _on_cellule_cliquee(coords: Vector2i) -> void:
	print("clic : jour=%d créneau=%d" % [coords.x, coords.y])
