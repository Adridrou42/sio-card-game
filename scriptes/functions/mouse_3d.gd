extends Camera3D

func _process(delta: float) -> void:
	var mouse_position := get_viewport().get_mouse_position()
	
	var ray_start: Vector3 = project_ray_origin(mouse_position)
	var direction: Vector3 = project_ray_normal(mouse_position)

	var space_state := get_world_3d().direct_space_state

	var p := PhysicsRayQueryParameters3D.create(ray_start, ray_start + direction * 100)
