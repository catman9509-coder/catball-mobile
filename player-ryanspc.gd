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
var bouncing = Global.bouncing
var speed = 10
var leap = Global.leap
var can_leap = true
var screen_size : Vector2i
var start_pos : Vector2
var current_scale
var hurt : bool
var health = Global.health
var has_upgrade : bool
var immunity = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_pos = position
	screen_size = get_window().size
	Global.load_data()
	$last_position_timer.start()
	
	Global.money_in_run = 0
func _process(delta: float) -> void:
	position_controll()
	
	normalize()
	var collision = move_and_collide(velocity * delta)
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		is_jumping = false
		jump_time = 0.0
	if Global.damage == true:
		get_hurt()
	if Global.enlargen_touched:
		if has_upgrade == false:
			enlargen()
			has_upgrade = true
			Global.enlargen_touched = false
		if scale == Vector2(1.5, 1.5) and has_upgrade == true:
			var upgrade = "enlargen"
			Global.upgrade_numbers[0] += 1
			Global.num_of_upgrades.append("enlargen")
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
		immunity = true
	if collision and bouncing:
		print("I collided with ", collision.get_collider().name)
		velocity.y = jump_force * 3.5
		bouncing = false
		immunity = false
	if can_leap:
		if Input.is_action_just_pressed("leap"):
			leap = true
			immunity = true
			velocity.x -= jump_velocity 
			$Timer.start()
			$leap_cooldown_timer.start()
			
			can_leap = false
	move_and_slide()
func _on_timer_timeout() -> void:
	if leap == true:
		velocity.x += jump_velocity * 3
	leap = false
	immunity = false
func _on_leap_cooldown_timer_timeout() -> void:
	can_leap = true
func player():
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("obstacle") and bouncing == true or body.has_method("building_object") and bouncing == true :
		body.health -= 7
	if body.has_method("obstacle") and leap == true or body.has_method("building_object") and leap == true:
			body.health -= 10
	if body.has_method("enemy") and leap == false or body.has_method("enemy") and bouncing == false:
		if immunity == false:
			get_hurt()
	if body.has_method("enemy") and leap == true or body.has_method("enemy") and bouncing == true:
		body.queue_free()
	if body.has_method("bullet"):
		print("working")
	if body.has_method("hazard"):
		get_hurt()
		


func _on_last_position_timer_timeout() -> void:
	Global.last_position = position.x
	Global.save()
	print(position.x)
	$last_position_timer.wait_time = 10.0
	$last_position_timer.start()
func enlargen():
	Global.enlargened = true
	if Global.enlargened == true:
		scale = Vector2(1.5, 1.5)
		current_scale = scale
		Global.health = 3
		Global.enlargened = false
		print(current_scale)
		
func normalize():
	
	has_upgrade = false
	if current_scale == Vector2(1.5, 1.5) and Global.health == 2:
		scale = Vector2(1, 1)
		current_scale = Vector2(1,1)
		velocity.y = 0
		self.visible = true
		hurt = false
func get_hurt():
	Global.health -= 1
	attacked()
func attacked():
	if Global.damage == true:
		Global.damage = false
	var immunity_timer = Timer.new()
	immunity_timer.wait_time = 1.0
	immunity_timer.one_shot = true
	add_child(immunity_timer)
	immunity_timer.timeout.connect(_on_immunity_timer_timeout)
	immunity_timer.start() 
	$AnimatedSprite2D.play("hurt")
	velocity.y -= 500
	immunity = true
func _on_immunity_timer_timeout():
	immunity = false
	$AnimatedSprite2D.play("default")
	velocity.y = 0 
func position_controll():
	if Global.player_return == true and leap == false:
		velocity.x = jump_velocity
		#Global.player_return = false
	if Global.player_still == true and leap == false:
		velocity.x = 0
		#Global.player_still = false
	
	
		

	
	

	
