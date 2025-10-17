extends RigidBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var position
	var linear_velocity
	
#	apply_central_impulse(linear_velocity)

		



func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		$detection_area/CollisionShape2D.disabled = true
		Global.damage = true
	
