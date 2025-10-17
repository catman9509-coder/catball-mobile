extends CanvasLayer
var menu_scene : PackedScene = load("res://game_menu.tscn")
var current_upgrade
var stored_upgrade = Global.num_of_upgrades



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	$currency.text = "money:" + str(Global.money_in_run)
	$upgrade_number.text = str(Global.upgrade_numbers[0] + Global.upgrade_numbers[1] + Global.upgrade_numbers[2])

func _on_menu_button_pressed() -> void:
	var menu = menu_scene.instantiate()
	add_child(menu)
	get_tree().paused = true

func _on_upgrade_button_pressed() -> void:
	var current_stored_upgrade = stored_upgrade[0]
	match current_stored_upgrade:
		"enlargen":
			Global.num_of_upgrades.remove_at(0)
			Global.enlargen_touched = true
		_:
			print("no upgrade")
