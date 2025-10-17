extends RigidBody2D
var health = 10
func _ready():
	obstacle()
	

func obstacle():
	pass
func building_object():
	pass
func _process(delta: float) -> void:
	if health <=0:
		queue_free()



func _on_life_span_timeout() -> void:
	self.queue_free()
