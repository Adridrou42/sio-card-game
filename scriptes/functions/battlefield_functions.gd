extends RefCounted

static func simple_movement(battlefield: Array, position: Array[int], distance: int) -> Array:
	# Initialisation
	var availables_tiles: Array = []
	# Pour chaque tuile
	for line in battlefield:
		for tile in line:
			# Calcule de la distance avec les coordonnées
			var pos = tile["tile"].get_meta("tile_position")
			var distance_to: int = abs(pos["x"] - position[0]) + abs(pos["z"] - position[1])
			# Si assez proche, ajout des coordonnées à la liste
			if distance_to <= distance:
				availables_tiles.append([pos["x"], pos["z"]])
	# Retour de la liste
	return availables_tiles
	
