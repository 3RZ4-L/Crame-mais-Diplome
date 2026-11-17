class_name PanelCartes
extends Panel

signal placer(card: ActionCard)
signal semaine_changee(semaine: int)
signal joueur_modifie(joueur: Player)

const CARD_PATHS: Array[String] = [
	"res://cards/Data/menage.tres",
	"res://cards/Data/nuit_blanche.tres",
	"res://cards/Data/prefecture.tres",
	"res://cards/Data/reviser.tres",
	"res://cards/Data/sport.tres",
	"res://cards/Data/amis.tres",
	"res://cards/Data/inscription.tres",
	"res://cards/Data/logement.tres",
	"res://cards/Data/job_weekday.tres",
	"res://cards/Data/job_weekend.tres",
	"res://cards/Data/repas.tres",
]

const COULEUR_PRET := Color(0.18, 0.55, 0.30)
const COULEUR_SURVOL := Color(0.25, 0.68, 0.38)
const COULEUR_APPUI := Color(0.12, 0.40, 0.22)
const COULEUR_BLOQUE := Color(0.80, 0.40, 0.15)

var card_view_scene: PackedScene = preload("res://cards/CardView.tscn")
var manager: CardManager
var player: Player
var _bouton_semaine: Button
var _partie_finie: bool = false
var _label_message: Label

@onready var _cards: VBoxContainer = $Cartes

func _ready() -> void:
	player = load("res://character_creation/Data/out/created_player.tres")
	if player == null:
		push_warning("Aucun personnage dans GameSession : joueur de test (rôle etudiant_etranger).")
		player = _make_test_player()

	var profile: StringName = &""
	if player.role != null:
		profile = player.role.id

	manager = CardManager.new(_load_cards())
	manager.start_game(profile)
	manager.availability_changed.connect(_populate)
	manager.availability_changed.connect(_maj_bouton_semaine)
	_creer_defilement()
	_creer_message()
	_creer_bouton_semaine()
	_populate()
	_maj_bouton_semaine()
	_print_stats("Départ")
	joueur_modifie.emit.call_deferred(player)

## Met la liste de cartes dans un ScrollContainer (créé en code pour ne pas toucher à la scène)
func _creer_defilement() -> void:
	var defilement := ScrollContainer.new()
	defilement.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	defilement.anchor_left = _cards.anchor_left
	defilement.anchor_right = _cards.anchor_right
	defilement.anchor_top = _cards.anchor_top
	defilement.anchor_bottom = 1.0
	defilement.offset_left = _cards.offset_left
	defilement.offset_right = _cards.offset_right
	defilement.offset_top = _cards.offset_top
	defilement.offset_bottom = -104
	add_child(defilement)
	_cards.reparent(defilement)
	_cards.size_flags_horizontal = Control.SIZE_EXPAND_FILL

## Style plein d'une couleur, coins arrondis
func _creer_style(couleur: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = couleur
	style.set_corner_radius_all(6)
	return style

## Bouton "Valider la semaine", créé en code en bas du panel
func _creer_bouton_semaine() -> void:
	_bouton_semaine = Button.new()
	_bouton_semaine.add_theme_font_size_override("font_size", 16)
	for nom_couleur in ["font_color", "font_hover_color", "font_pressed_color", "font_disabled_color"]:
		_bouton_semaine.add_theme_color_override(nom_couleur, Color.WHITE)
	_bouton_semaine.add_theme_stylebox_override("normal", _creer_style(COULEUR_PRET))
	_bouton_semaine.add_theme_stylebox_override("hover", _creer_style(COULEUR_SURVOL))
	_bouton_semaine.add_theme_stylebox_override("pressed", _creer_style(COULEUR_APPUI))
	_bouton_semaine.add_theme_stylebox_override("disabled", _creer_style(COULEUR_BLOQUE))
	_bouton_semaine.anchor_left = 0.0
	_bouton_semaine.anchor_right = 1.0
	_bouton_semaine.anchor_top = 1.0
	_bouton_semaine.anchor_bottom = 1.0
	_bouton_semaine.offset_left = 8
	_bouton_semaine.offset_right = -8
	_bouton_semaine.offset_top = -56
	_bouton_semaine.offset_bottom = -8
	_bouton_semaine.pressed.connect(_on_valider_semaine)
	add_child(_bouton_semaine)

## Met à jour le texte et l'état du bouton selon la semaine et les cartes obligatoires
func _maj_bouton_semaine() -> void:
	var semaine: int = manager.get_current_week()
	if not manager.can_advance_week():
		_bouton_semaine.text = "Cartes obligatoires à placer"
		_bouton_semaine.disabled = true
	elif manager.is_last_week():
		_bouton_semaine.text = "Passer les examens"
		_bouton_semaine.disabled = false
	else:
		_bouton_semaine.text = "Valider la semaine %d / %d" % [semaine, CardManager.MAX_WEEK]
		_bouton_semaine.disabled = false

func _on_valider_semaine() -> void:
	if _partie_finie:
		return
	if manager.is_last_week():
		_terminer_partie()
		return
	if manager.advance_week():
		var semaine: int = manager.get_current_week()
		print("=== Semaine %d ===" % semaine)
		semaine_changee.emit(semaine)
		_print_stats("Début semaine %d" % semaine)
		joueur_modifie.emit(player)

## Game over immédiat si la santé mentale tombe à 0
func _verifier_game_over() -> void:
	if not _partie_finie and GameResult.est_abandon(player):
		_terminer_partie()

func _terminer_partie() -> void:
	_partie_finie = true
	var resultat: Dictionary = GameResult.evaluer(player)
	print("FIN : %s | score = %d" % [resultat["fin"], resultat["score"]])
	_print_stats("Final")
	_afficher_ecran_fin(resultat)

## Écran de fin plein écran, créé en code
func _afficher_ecran_fin(resultat: Dictionary) -> void:
	var couche := CanvasLayer.new()
	couche.layer = 10
	add_child(couche)

	var fond := ColorRect.new()
	fond.color = Color(0.05, 0.07, 0.12, 0.92)
	fond.set_anchors_preset(Control.PRESET_FULL_RECT)
	couche.add_child(fond)

	var centre := CenterContainer.new()
	centre.set_anchors_preset(Control.PRESET_FULL_RECT)
	couche.add_child(centre)

	var boite := VBoxContainer.new()
	boite.add_theme_constant_override("separation", 16)
	centre.add_child(boite)

	boite.add_child(_creer_label(resultat["fin"], 36))
	boite.add_child(_creer_label(resultat["message"], 20))
	boite.add_child(_creer_label("Score : %d" % resultat["score"], 28))
	boite.add_child(_creer_label("Santé mentale %d | Réussite %d | Argent %d €" % [player.mental_health, player.intelligence, player.money], 18))

	var rejouer := Button.new()
	rejouer.text = "Rejouer"
	rejouer.custom_minimum_size = Vector2(0, 48)
	rejouer.pressed.connect(_on_rejouer)
	boite.add_child(rejouer)

func _creer_label(texte: String, taille: int) -> Label:
	var label := Label.new()
	label.text = texte
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.custom_minimum_size = Vector2(700, 0)
	label.add_theme_font_size_override("font_size", taille)
	return label

func _on_rejouer() -> void:
	get_tree().reload_current_scene()

## Joueur de test : valeurs lues telles quelles sur le rôle d'Oleksii
func _make_test_player() -> Player:
	var role: PlayerRole = load("res://character_creation/Data/etudiant_etranger.tres")
	var stats: Dictionary[StringName, int] = {
		&"mental_health": role.base_mental_health,
		&"intelligence": role.base_intelligence,
		&"mobility": role.base_mobility,
		&"endurance": role.base_endurance,
		&"discipline": role.base_discipline,
		&"motivation": role.base_motivation
	}
	return Player.new(role, stats, role.base_money, role.starting_buffs, role.starting_debuffs)

func _load_cards() -> Array[ActionCard]:
	var result: Array[ActionCard] = []
	for path in CARD_PATHS:
		var card: ActionCard = load(path)
		result.append(card)
	return result

func _populate() -> void:
	for child in _cards.get_children():
		child.queue_free()

	for card in manager.get_available_cards():
		var view: CardView = card_view_scene.instantiate()
		_cards.add_child(view)
		view.setup(card)
		_personnaliser_carte(view, card)
		view.card_clicked.connect(_on_card_clicked)
		_laisser_passer_la_molette(view)

## Les cartes laissent passer la molette de la souris au ScrollContainer
func _laisser_passer_la_molette(view: CardView) -> void:
	view.mouse_filter = Control.MOUSE_FILTER_PASS
	var bouton: Button = view.find_child("Button", true, false) as Button
	if bouton != null:
		bouton.mouse_filter = Control.MOUSE_FILTER_PASS

func _on_card_clicked(view: CardView) -> void:
	placer.emit(view.card)

## Appelé par l'EDT une fois la carte réellement posée dans la grille
func valider_placement(card: ActionCard) -> void:
	if _partie_finie:
		return
	if manager.place_card(card, player):
		_print_stats("Après « %s »" % card.title)
		joueur_modifie.emit(player)
		_verifier_game_over()

func _print_stats(label: String) -> void:
	print("[%s] santé mentale=%d | intelligence=%d | mobilité=%d | endurance=%d | discipline=%d | motivation=%d | argent=%d" % [
		label, player.mental_health, player.intelligence, player.mobility,
		player.endurance, player.discipline, player.motivation, player.money
	])

## Zone de message au-dessus du bouton (refus de placement, infos)
func _creer_message() -> void:
	_label_message = Label.new()
	_label_message.anchor_left = 0.0
	_label_message.anchor_right = 1.0
	_label_message.anchor_top = 1.0
	_label_message.anchor_bottom = 1.0
	_label_message.offset_left = 8
	_label_message.offset_right = -8
	_label_message.offset_top = -100
	_label_message.offset_bottom = -60
	_label_message.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_label_message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label_message.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	_label_message.add_theme_font_size_override("font_size", 12)
	_label_message.add_theme_color_override("font_color", Color(1.0, 0.75, 0.4))
	add_child(_label_message)

## Affiche un message pendant 4 secondes
func afficher_message(texte: String) -> void:
	_label_message.text = texte
	await get_tree().create_timer(4.0).timeout
	if is_instance_valid(_label_message) and _label_message.text == texte:
		_label_message.text = ""

## Affiche sur la carte son horaire, sa durée et le nombre de placements restants
func _personnaliser_carte(view: CardView, card: ActionCard) -> void:
	var titre: Label = view.find_child("Title", true, false) as Label
	var description: Label = view.find_child("Description", true, false) as Label
	if titre != null and card.max_per_week > 1:
		titre.text = "%s ×%d" % [card.title, manager.get_remaining(card)]
	if description != null:
		description.text = card.format_placement()
