extends CharacterBody2D
var bomb_scene : PackedScene = load("res://bomb.tscn")
var bombs = []
var possible_direction = ["right", "left", "none"]
var direction = "none"
const SPEED = 100.0
var has_bomb = false
var move = true
var can_throw = true
var holding_bomb = false

func _ready():
	movement()	
	create_bomb()
	bomber()
	enemy()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	move_and_slide()
	if holding_bomb == true:
		$bomb.position = $bomb_holding_point.position
	for body in $detection_area.get_overlapping_bodies():
		if body.has_method("player"):
			move = false
			if has_bomb:
				holding_bomb = false
				throw_bomb(body)
		
				

func movement():
	if move == true:
		var current_direction = possible_direction[randi() % possible_direction.size()]
		print(current_direction)
		if current_direction == "right":
			timer_starter()
			velocity.x += SPEED
		if current_direction == "left":
			timer_starter()
			velocity.x -= SPEED
		if current_direction == "none":
			timer_starter()
			velocity.x = 0
func timer_starter():
	$movement_starter_timer.wait_time = randi_range(5.0, 10.0)
	$movement_starter_timer.start()

func _on_movement_timer_timeout() -> void:
	movement()

func _on_movement_starter_timer_timeout() -> void:
	$movement_timer.wait_time = randi_range(5.0, 10.0)
	$movement_timer.start()
	velocity.x = 0


func _on_area_2d_body_entered(body: Node2D) -> void:
	velocity.x = 0 
	$movement_timer.start()
	if body.has_method("player"):
		queue_free()
	
func _on_detection_area_body_entered(body: Node2D) -> void:
	#if body.has_method("player"):
		#move = false
		#if has_bomb:
			#holding_bomb = false
			#throw_bomb(body)
	#else:
	pass
func bomber():
	pass
func enemy():
	pass
		
func create_bomb():
	if has_bomb == false:
		var bomb = bomb_scene.instantiate()
		var starting_point = Vector2($bomb_holding_point.position.x, $bomb_holding_point.position.y)
		has_bomb = true
		bomb.position = starting_point
		add_child(bomb)
		holding_bomb = true
	

		
		
		

func throw_bomb(body):
	if can_throw:
		if body.position.x > self.position.x:
			$bomb.gravity_scale = 2
			$bomb.mass = 2
			$bomb.linear_velocity.x = (body.position.x - self.position.x) * 2
			$bomb.linear_velocity.y = -400
		if self.position.x > body.position.x:
			$bomb.gravity_scale = 2
			$bomb.mass = 2
			$bomb.linear_velocity.x = (body.position.x - self.position.x) * 2
			$bomb.linear_velocity.y = -400
			
		
		$bomb_spawn_timer.wait_time = 3.0
		$bomb_spawn_timer.start()
		can_throw = false
		has_bomb = false
		holding_bomb = false

	

	
	
		

func _on_detection_area_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		move = true


func _on_bomb_spawn_timer_timeout() -> void:
	remove_child($bomb)
	create_bomb()
	$throw_time.wait_time = 2.0
	$throw_time.start()
	
	


func _on_throw_time_timeout() -> void:
	can_throw = true
	

	
