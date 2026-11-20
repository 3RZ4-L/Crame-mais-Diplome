class_name ThemeCouleurs
extends Theme

## Vrai Theme Godot : valide dans la case Theme d un noeud (il ne change rien tout seul).
## Le style global est applique par l autoload ThemeLuxe.

## Une palette de couleurs du jeu (jour, nuit, ...).
## Nouveau thème : clic droit dans ui/themes -> Nouvelle ressource -> ThemeCouleurs,
## puis régler chaque couleur dans l'inspecteur.
## Lire une couleur dans un script : Palette.actif.texte, Palette.actif.fond, ...

@export var nom: String = "Jour"

@export_group("Fonds")
@export var fond: Color = Color("fbf7ec")
@export var panneau: Color = Color("fffdf7")
@export var panneau_clair: Color = Color("f4ecd3")
@export var colonne: Color = Color("f3ecd8")
@export var cours: Color = Color("cfe0f5")
@export var pause: Color = Color("ece5cf")
@export var ligne: Color = Color(0.72, 0.58, 0.15, 0.25)
@export var ombre: Color = Color(0.25, 0.18, 0.0, 0.18)

@export_group("Dorures")
@export var dore: Color = Color("c9a227")
@export var dore_clair: Color = Color("ecd488")
@export var dore_fonce: Color = Color("b8932a")
@export var dore_texte: Color = Color("7a5c00")

@export_group("Textes et accents")
@export var texte: Color = Color("1f2a44")
@export var texte_doux: Color = Color("5b6478")
@export var orange: Color = Color("c2691a")
@export var rouge: Color = Color("b3262e")

@export_group("Cartes")
@export var carte_defaut: Color = Color("e4e0d2")
@export var carte_obligatoire: Color = Color("f4acb7")
@export var carte_sante: Color = Color("a9c4ee")
@export var carte_intelligence: Color = Color("b9dfc4")
@export var carte_motivation: Color = Color("d4c8f5")
@export var carte_argent: Color = Color("f1d79a")
@export var carte_endurance: Color = Color("f6c3b3")
@export var carte_mobilite: Color = Color("a9dde3")
@export var carte_discipline: Color = Color("d6d9e2")

@export_group("Boutons")
@export var bouton_fond: Color = Color("fffdf7")
@export var bouton_survol: Color = Color("ecd488")
@export var bouton_appui: Color = Color("c9a227")
@export var bouton_desactive: Color = Color("f4ecd3")
@export var bouton_texte_survol: Color = Color("1f2a44")
