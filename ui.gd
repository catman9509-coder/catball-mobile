extends CanvasLayer
var menu_scene : PackedScene = load("res://game_menu.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$currency.text = "money:" + str(Global.money_in_run)


func _on_menu_button_pressed() -> void:
	var menu = menu_scene.instantiate()
	add_child(menu)
	get_tree().paused = true
