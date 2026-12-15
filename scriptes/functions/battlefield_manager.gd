extends Node3D

const battlefield_functions = preload("res://scriptes/functions/battlefield_functions.gd")

@export var battlefield_tile: PackedScene
@export var entity: PackedScene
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

@onready var camera_default_orientation := camera.rotation_degrees
var camera_rotation_coef: float = 0.01
var camera_rotation_smoothing: float = 2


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
				
			battlefield[z].append({
				"tile" : instanciate_tile(x, z, tile_color),
				"on_top" : null})
				
	add_entity(1, 2)


func _process(delta: float) -> void:
	# Orientation de la caméra en fonction de la souris
	following_mouse_camera(delta)
	
	# Détection des tuiles avec la souris
	hover_tiles()
	
	# Surbrillance de la tuile survolée
	if previous_hovered_tile != hovered_tile:
		if previous_hovered_tile != null:
			previous_hovered_tile.change_light(Color(0.0, 0.0, 0.0, 1.0))
		if hovered_tile != null:
			hovered_tile.change_light(Color(0.6, 0.6, 0.6, 1.0))
		previous_hovered_tile = hovered_tile
	
	# Sélection de la tuile
	if Input.is_action_just_pressed("action") \
		and hovered_tile != null\
		and battlefield[hovered_tile.get_meta("tile_position")["z"]][hovered_tile.get_meta("tile_position")["x"]]["on_top"] != null:
		selected_tile = hovered_tile
		var active_tiles: Array = battlefield_functions.simple_movement(battlefield, [selected_tile.get_meta("tile_position")["x"], selected_tile.get_meta("tile_position")["z"]], 2)
		for tile in active_tiles:
			battlefield[tile[1]][tile[0]]["tile"].change_light(Color(0.0, 0.2, 1.0, 1.0))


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
	
	
func add_entity(position_x: int, position_z: int) -> void:
	# Ajoute une entité
	var this_entity = entity.instantiate()
	battlefield[2][1]["on_top"] = entity.instantiate()
	get_tree().current_scene.add_child(this_entity)
	
	# Définit ses attributs
	this_entity.position = Vector3(position_x, 1, position_z)
	
	
	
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



func following_mouse_camera(delta: float) -> void:
	# Récupération des données
	var mouse_position := camera.get_viewport().get_mouse_position()
	var camera_size := camera.get_viewport().get_visible_rect().size
	
	# Définition de l'orientation de la caméra
	var target_rotation := Vector3(
		camera_default_orientation.x - (mouse_position.y - (camera_size.y / 2)) * camera_rotation_coef,
		camera_default_orientation.y - (mouse_position.x - (camera_size.x / 2)) * camera_rotation_coef,
		camera_default_orientation.z
	)
	camera.rotation_degrees = camera.rotation_degrees.lerp(
		target_rotation, camera_rotation_smoothing * delta
	)
