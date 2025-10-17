extends CharacterBody2D
var bullet : PackedScene = load("res://bullet.tscn")
var possible_direction = ["right", "left", "none"]
var direction = "none"
var move = true
const SPEED = 100.0
var can_shoot = false



func _ready():
	movement()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	move_and_slide()
	for body in $detection_area.get_overlapping_bodies():
		if body.has_method("player"):
			shoot(body)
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
	print("timerstarted")
	$shooter_movement_starter_timer.wait_time = randi_range(5.0, 10.0)
	$shooter_movement_starter_timer.start()


func _on_shooter_movement_starter_timer_timeout() -> void:
	$shooter_movement_timer.wait_time = randi_range(2.0, 10.0)
	$shooter_movement_timer.start()
	velocity.x = 0

func _on_shooter_movement_timer_timeout() -> void:
	movement()
func shoot(body):
	if can_shoot == false:
		var projectile = bullet.instantiate()
		add_child(projectile)
		projectile.position = $Marker2D.position
		if body.position.x < self.position.x:
			projectile.linear_velocity.x = -200
			projectile.linear_velocity.y = -0.001
		if body.position.x > self.position.x:
			projectile.linear_velocity.x = 200
			projectile.linear_velocity.y = -0.001
		can_shoot = true
		$fire_cooldown.start()
func enemy():
	pass
func shooter():
	pass
		
	#	projectile.linear_velocity.x = (self.position.x - body.position.x) * 2
func fire(body):
	pass

		
	


func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		move = false
		shoot(body)



func _on_fire_cooldown_timeout() -> void:
	can_shoot = false


func _on_detection_area_body_exited(body: Node2D) -> void:
	move = true
