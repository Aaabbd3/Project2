extends Area3D

func _process(delta: float) -> void:
	if has_overlapping_bodies():
		var Ball = get_overlapping_bodies()
		if len(Ball) > 0:
			Ball[0].global_position = Vector3(0, 5, 0)
			Ball[0].linear_velocity = Vector3(0,0,0)
			Ball[0].angular_velocity = Vector3(0,0,0)
