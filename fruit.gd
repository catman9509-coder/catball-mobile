extends RigidBody2D
func _ready():
	obstacle()
	

func obstacle():
	pass



func _on_life_span_timeout() -> void:
	self.queue_free()
