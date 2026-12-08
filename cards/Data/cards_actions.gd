extends ActionCard

var EDT := load("res://edt/Scripts/EDTData.tres")

func nuit_blanche(semaine:int, day: int) -> void:
	var jour = EDT.emploie_du_temps[semaine][day]
	for j in range(jour.size() - 1, -1, -1):
		var c: Dictionary = jour[j]
		if c["debut"] < 9:
			jour.remove_at(j)
