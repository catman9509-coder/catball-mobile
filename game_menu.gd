extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_settings_pressed() -> void:
	pass # Replace with function body.
	


func _on_resume_pressed() -> void:
	if get_tree().paused:
		get_tree().paused = false
	self.queue_free()


func _on_menu_pressed() -> void:
	if get_tree().paused:
		get_tree().paused = false
	get_tree().change_scene_to_file("res://main_game_menu.tscn")


func _on_testart_pressed() -> void:
	if get_tree().paused:
		get_tree().paused = false
	get_tree().change_scene_to_file("res://node_2d.tscn")
