extends Resource
class_name EDTData

@export var semaine_active: int = 0

var semaine1: Dictionary = {
	0: [
		{"debut": 1,  "duree": 4, "nom": "S12 - TP\nBlindauer E.\n207", "type": 0},
		{"debut": 5,  "duree": 4, "nom": "P12 - TP\nRichard Véronique\n209", "type": 0},
		{"debut": 9,  "duree": 3, "nom": "\n", "type": 0},
		{"debut": 12, "duree": 4, "nom": "C12 - TD\nTrestini Marc\n104", "type": 0},
		{"debut": 16, "duree": 4, "nom": "Projets SAÉ\n109", "type": 0},
	],
	1: [
		{"debut": 5,  "duree": 4, "nom": "P12 - TD\nBralet Antoine\n207", "type": 0},
		{"debut": 9,  "duree": 3, "nom": "\n", "type": 0},
		{"debut": 12, "duree": 4, "nom": "D12 - TD\nDufosse Laurent\n108", "type": 0},
		{"debut": 16, "duree": 4, "nom": "D12 - TP\nDufosse Laurent\n207", "type": 0},
	],
	2: [
		{"debut": 1,  "duree": 4, "nom": "Projet SAE14\nBraud Agnes\nKieffer Eric", "type": 0},
		{"debut": 5,  "duree": 4, "nom": "Projet SAE13 - S12\nBlindauer E.\nAyadi Ali", "type": 0},
		{"debut": 9,  "duree": 3, "nom": "\n", "type": 0},
		{"debut": 12, "duree": 4, "nom": "M12 - TP\nKetterlin Alain\n209", "type": 0},
		{"debut": 16, "duree": 4, "nom": "S12 - TP\nBlindauer E.\n210", "type": 0},
	],
	3: [
		{"debut": 1,  "duree": 4, "nom": "M12 - TD\nLam Francis\n104", "type": 0},
		{"debut": 5,  "duree": 4, "nom": "S12 - TP\nBlindauer E.\n205", "type": 0},
		{"debut": 9,  "duree": 3, "nom": "\n", "type": 0},
		{"debut": 12, "duree": 4, "nom": "E12 - TP\nMosser Rene\n108", "type": 0},
		{"debut": 16, "duree": 4, "nom": "W12 - TP\nLeclercq Vincent\n212", "type": 0},
	],
	4: [
		{"debut": 1,  "duree": 4, "nom": "M12 - TD\nLam Francis\n104", "type": 0},
		{"debut": 5,  "duree": 4, "nom": "E12 - TD\nMosser Rene\n104", "type": 0},
		{"debut": 9,  "duree": 3, "nom": "\n", "type": 0},
		{"debut": 12, "duree": 4, "nom": "P12 - TP\nRichard Véronique\n205", "type": 0},
		{"debut": 16, "duree": 4, "nom": "L12 - TP\nWesterduin Nicole\n008", "type": 0},
	],
	5: [
		{"debut": 9,  "duree": 3, "nom": "\n", "type": 0},
	],
	6: [
		{"debut": 9,  "duree": 3, "nom": "\n", "type": 0},
	],
}

@export var emploie_du_temps: Dictionary = {
	0: semaine1,
}
