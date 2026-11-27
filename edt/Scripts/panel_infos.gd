extends Panel

## Barre d'infos du haut : mise à jour à chaque changement du joueur
## (le signal joueur_modifie du panel de cartes est relié à afficher() dans InterfaceEDT.tscn)
func afficher(joueur: Player) -> void:
	%LblReussite.text = "Réussite scolaire: " + str((joueur.intelligence + joueur.discipline - joueur.mental_health) * joueur.motivation)
	%LblRessources.text = "Ressources financière : " + str(joueur.money)
	%LbLSanteMentale.text = "Santé mentale: " + str(joueur.mental_health)
