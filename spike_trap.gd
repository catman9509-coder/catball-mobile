extends StaticBody2D
var started = false
var attacking 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.one_shot = true
	$duration_timer.one_shot = true
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	$AnimatedSprite2D.play("attack")
	$attack_area/CollisionShape2D.disabled = false
	attacking = true
	$duration_timer.start()

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		$Timer.start()







func _on_duration_timer_timeout() -> void:
	$AnimatedSprite2D.play("static")
	$attack_area/CollisionShape2D.disabled = true
func attack():
	attacking = false
	Global.damage  = true


func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.has_method("player") and attacking:
		attack()
		
