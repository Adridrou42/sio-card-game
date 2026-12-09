extends Node3D

@export var battlefield_tile: PackedScene
@export var camera: Camera3D

var battlefield: Array = []
@export var battlefield_size: Array = [11,5]
@export var battlefield_appear_zone: int = 3

@export var opacity: float = 0.5
@export var colors: Dictionary = {
	"neutral" = Color(0.500, 0.500, 0.500, opacity),
	"you" = Color(0.083, 0.0, 1.0, opacity),
	"allies" = Color(0.0, 1.0, 0.233, opacity),
	"ennemies" = Color(1.0, 0.0, 0.0, opacity)
}

var hovered_tile = null
var previous_hovered_tile = null
var selected_tile = null


func _ready() -> void:
	# Dessine le terrain
	for z in range(battlefield_size[1]):
		battlefield.append([])
		for x in range(battlefield_size[0]):
			var tile_color: Color = colors["neutral"]
			if x + 1 <= battlefield_appear_zone:
				tile_color = colors["you"]
			if x + 1 > battlefield_size[0] - battlefield_appear_zone:
				tile_color = colors["ennemies"]
			battlefield[z].append(instanciate_tile(x, z, tile_color))


func _process(delta: float) -> void:
	# Détection des tuiles avec la souris
	hover_tiles()
	
	# Surbrillance de la tuile survolée
	if previous_hovered_tile != hovered_tile:
		if previous_hovered_tile != null:
			previous_hovered_tile.change_light(Color(0.0, 0.0, 0.0, 1.0))
		if hovered_tile != null:
			hovered_tile.change_light(Color(0.6, 0.6, 0.6, 1.0))
		previous_hovered_tile = hovered_tile


func instanciate_tile(x, z, color) -> StaticBody3D:
	# Instanciation
	var tile = battlefield_tile.instantiate()
	var mesh = tile.get_node("Mesh")
	
	# Unicité des meshs
	mesh.mesh = mesh.mesh.duplicate()
	mesh.mesh.material = mesh.mesh.material.duplicate()
	
	# Placement
	get_tree().current_scene.add_child(tile)
	
	# Définition de la position et de la couleur
	tile.change_color(color)
	tile.position = Vector3(x, 0, z)
	tile.set_meta("tile_position", {"x" : x, "z" : z})
	
	return tile
	
	
func hover_tiles():
	# Convertion des positions de la souris en Vector3
	var mouse_position := camera.get_viewport().get_mouse_position()
	var ray_start: Vector3 = camera.project_ray_origin(mouse_position)
	var direction: Vector3 = camera.project_ray_normal(mouse_position)
	
	# Lancement d'un rayon qui détecte les collisions
	var ray := PhysicsRayQueryParameters3D.create(ray_start, ray_start + direction * 100)
	var space_state := camera.get_world_3d().direct_space_state.intersect_ray(ray)
	
	# Retourne l'objet touché par la collision
	if !space_state.is_empty():
		hovered_tile = space_state.collider
	else:
		hovered_tile = null
