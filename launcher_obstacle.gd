extends StaticBody2D
var projectile_scene : PackedScene = load("res://projectile.tscn")
var projectile_exists
var can_shoot = true
var ascending


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if projectile_exists:
		if ascending:
			$projectile.linear_velocity = Vector2(0, -800)
		if $projectile.position.y < $y_limit.position.y:
			ascending = false
			$projectile.linear_velocity = Vector2(0, +500)
		if $projectile.position.y > $spawn_point.position.y + 100:
			
			remove_child($projectile)
			projectile_exists = false

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		create()


func _on_cooldown_timer_timeout() -> void:
	pass # Replace with function body.
func create():
	var projectile = projectile_scene.instantiate()
	projectile.position = $spawn_point.position 
	add_child(projectile)
	projectile_exists = true
	ascending = true
	
