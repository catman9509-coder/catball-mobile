extends CharacterBody2D
var jump_velocity = -500
var jump_force := -200.0
var gravity := 900.0
var jump_speed = -400
var Vlocity := Vector2.ZERO
var is_jumping := false
var hold_time := 0.0
var hold_minimum := 0.2 # seconds
var jump_time = 0.0
var max_jump_time = 0.5
var bouncing = false
var speed = 10
var leap = false
var can_leap = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.load_data()
	$last_position_timer.start()
	
	Global.money_in_run = 0
func _process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		is_jumping = false
		jump_time = 0.0
	if Global.enlargen_touched:
		enlargen()
		
	if Input.is_action_pressed("jump") and is_on_floor():
		is_jumping = true
		velocity.y = jump_force * delta
	if is_jumping:
		if Input.is_action_pressed("jump") and jump_time < max_jump_time and position.y > 100:
			velocity.y = jump_force * 2
			jump_time += delta
		else:
			is_jumping = false			
	if Input.is_action_just_pressed("jump") and not is_on_floor():
		velocity.y -= jump_force * 2
		bouncing = true 
		Global.bouncing = true
	if collision and bouncing:
		print("I collided with ", collision.get_collider().name)
		velocity.y = jump_force * 3
		bouncing = false
		Global.bouncing = false
	if collision:
		pass
	if can_leap:
		if Input.is_action_just_pressed("leap"):
			leap = true
			Global.leap = true
			velocity.x -= jump_velocity 
			$Timer.start()
			$leap_cooldown_timer.start()
			can_leap = false
	move_and_slide()
func _on_timer_timeout() -> void:
	if leap == true:
		velocity.x += jump_velocity * 3
	leap = false
	Global.leap = false
func _on_leap_cooldown_timer_timeout() -> void:
	can_leap = true
func player():
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("obstacle") and bouncing == true or leap == true:
		body.queue_free()
	if body.has_method("shooter"):
		body.queue_free()
	if body.has_method("bullet"):
		Global.health -= 1
		print("shot")


func _on_last_position_timer_timeout() -> void:
	Global.last_position = position.x
	Global.save()
	print(position.x)
	$last_position_timer.wait_time = 10.0
	$last_position_timer.start()
func enlargen():
	if Global.enlargened == true:
		scale *= 1.5
		Global.enlargened = false

	
