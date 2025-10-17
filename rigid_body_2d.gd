extends RigidBody2D
var crashed_into : bool
var health = 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	RigidBody2D.FREEZE_MODE_KINEMATIC
	freeze = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	die()


func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		set_deferred("freeze", false)
		crashed_into = true
	if body.has_method("explosive"):
		set_deferred("freeze", false)
		crashed_into = true
func building_object():
	pass
func die():
	if health <= 0:
		queue_free() 
	
