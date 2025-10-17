extends RigidBody2D




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var linear_velocity = Vector2.ZERO
	var position = Vector2.ZERO
	
	apply_central_impulse(linear_velocity)
#func bullet():
#	pass
func hazard():
	pass

func _on_life_time_timeout() -> void:
	queue_free()
