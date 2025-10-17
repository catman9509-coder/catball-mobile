extends CanvasLayer
var owned_skins = []
var skin_slot : PackedScene = preload("res://skin.tscn")
var skin_limit = 8



var skin_row = load("res://skin_row.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_skin_slot()
	show_num_of_upgrades()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func create_skin_slot():
	var column = $Control/MarginContainer/ScrollContainer/VBoxContainer
	var current_skin_row = skin_row.instantiate()
	column.add_child(current_skin_row)
	for image in Global.purchased_skins:
		var place
		place = Global.purchased_skins.find(image)
		var amount_of_skins = current_skin_row.get_child_count()
		if amount_of_skins >= skin_limit:
			current_skin_row = skin_row.instantiate()
			column.add_child(current_skin_row)
			
		var owned_skin = skin_slot.instantiate()
		owned_skin.place = place
		owned_skin.get_node("image").texture = image
		current_skin_row.add_child(owned_skin)
		if owned_skin.equipped == true:
			for skin in skin_row:
				if image != owned_skin:
					skin.equipped = false

	





func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_game_menu.tscn")
func show_num_of_upgrades():
	var place = 0
	var upgrades = []
	upgrades.append($upgrade_1)
	for label in upgrades:
		label.text = str(Global.upgrade_numbers[place])
		place += 1
