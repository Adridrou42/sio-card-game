extends StaticBody3D

@onready var mesh := $Mesh


func change_color(color: Color) -> void:
	mesh.mesh.material.albedo_color = color


func change_light(color: Color) -> void:
	mesh.mesh.material.emission = color
