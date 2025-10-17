extends CharacterBody2D


var SPEED = 1000.0
var right_speed = 2000.0
var push : bool


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()
func pusher():
	pass
func enemy():
	pass
func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		$push_time.start()
		velocity.x -= SPEED
		push = true


func _on_detection_area_right_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		$push_time.start()
		velocity.x += right_speed
		push = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		if push:
			Global.health -= 1
	
func _on_push_time_timeout() -> void:
	velocity.x = 0
	push = false
func _on_push_cooldown_timeout() -> void:
	pass # Replace with function body.


func _on_weak_spot_body_entered(body: Node2D) -> void:
	if body.has_method("player") and Global.bouncing == true or Global.leap == true:
		self.queue_free()
		
