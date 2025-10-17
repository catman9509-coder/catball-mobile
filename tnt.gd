extends RigidBody2D
var started = false
var auto_start
var thrown
var stationary
var start
var can_start = true
var exploding = false

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for body in $Area2D.get_overlapping_bodies():
		if body.has_method("building_object"):
			if exploding == true:
				body.health -= 10
func explosive():
	pass
func explode():
		$explosion_timer.start()
		$AnimatedSprite2D.play("exploding")

		
	
		
	


func _on_explosion_timer_timeout() -> void:
	$AnimationPlayer.play("exploding")
	var duration_timer = Timer.new()
	duration_timer.wait_time = 1.0
	duration_timer.one_shot = true
	add_child(duration_timer)
	duration_timer.timeout.connect(_on_duration_timer_timeout)
	duration_timer.start()
	exploding = true
	print("working")
func _on_duration_timer_timeout():
	print("exploded")
	queue_free()
	
	
	
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		if can_start:
			explode()
			can_start = false
	if body.has_method("building_object"):
		if can_start:
			explode()
			can_start = false
