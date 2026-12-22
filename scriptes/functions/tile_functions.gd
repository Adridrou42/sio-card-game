extends StaticBody3D

@onready var mesh := $Mesh
var previous_light: Color = Color(0.0, 0.0, 0.0, 1.0)
var highlight_color: Color = Color(0.38, 0.38, 0.38, 1.0)

func set_color(color: Color) -> void:
	mesh.mesh.material.albedo_color = color

func set_light(color: Color) -> void:
	mesh.mesh.material.emission = color
	previous_light = color

func highlight(status: bool = true) -> void:
	if status:
		previous_light = mesh.mesh.material.emission
		mesh.mesh.material.emission = highlight_color
	else:
		mesh.mesh.material.emission = previous_light
