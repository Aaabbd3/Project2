extends Area3D

func _process(delta: float) -> void:
	if has_overlapping_bodies():
		var Ball = get_overlapping_bodies()
		if len(Ball) > 0:
			Ball[0].queue_free()
