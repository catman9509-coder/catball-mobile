extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Global.level_change = true
		Global.level_changer()
	if body.has_method("enemy"):
		body.queue_free()
		

func _on_area_2d_body_exited(body: Node2D) -> void:
	pass
