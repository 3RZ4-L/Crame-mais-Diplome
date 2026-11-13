class_name GameResult
extends RefCounted

## Valeurs provisoires, à valider avec l'équipe
const SEUIL_REUSSITE: int = 5  # intelligence minimale pour valider l'année
const SEUIL_SEREIN: int = 6    # santé mentale minimale pour finir "serein"

## Fin immédiate : la santé mentale est tombée à 0
static func est_abandon(joueur: Player) -> bool:
	return joueur.mental_health <= 0

static func calculer_score(joueur: Player) -> int:
	var bonus: int = joueur.endurance + joueur.discipline + joueur.motivation
	return joueur.mental_health * 100 + joueur.intelligence * 100 + bonus * 10 + int(joueur.money / 10.0)

## Retourne { "fin": nom de la fin, "message": texte, "score": nombre }
static func evaluer(joueur: Player) -> Dictionary:
	var fin: String
	var message: String
	if est_abandon(joueur):
		fin = "Abandon pour santé mentale"
		message = "Ta santé mentale est tombée à zéro : tu as décroché."
	elif joueur.intelligence < SEUIL_REUSSITE:
		fin = "Échec académique"
		message = "Tu n'as pas assez de réussite scolaire pour valider l'année."
	elif joueur.mental_health >= SEUIL_SEREIN:
		fin = "Diplômé serein"
		message = "Tu as ton diplôme et tu es en forme. Bravo !"
	else:
		fin = "Diplômé épuisé"
		message = "Tu as ton diplôme, mais de justesse et à bout de forces."
	return {"fin": fin, "message": message, "score": calculer_score(joueur)}
