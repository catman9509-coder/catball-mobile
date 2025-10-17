extends RigidBody2D
var x_speed = 0
var y_speed = 0
var max_speed = 200

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var linear_velocity = Vector2.ZERO
	var position = Vector2.ZERO
	var gravity_scale
	var mass
	#if Global.bomb_throw == true:
		#queue_free()
		#Global.bomb_throw = false
	#if Global.bomb_throw == false:
		#$detection_area/CollisionShape2D.disabled = true

	apply_central_impulse(linear_velocity)
	#_integrate_forces(self)
	
#func _integrate_forces(state):
	#state.linear_velocity = Vector2(0, 0)

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		queue_free()
		Global.health -= 1
		get_parent().holding_bomb = false
		get_parent().has_bomb = false
