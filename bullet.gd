extends RigidBody2D




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var linear_velocity = Vector2.ZERO
	var position = Vector2.ZERO
	
	apply_central_impulse(linear_velocity)
func bullet():
	pass


func _on_life_time_timeout() -> void:
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		queue_free()
