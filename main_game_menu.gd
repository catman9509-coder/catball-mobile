extends Control
var shop : PackedScene = load("res://shop.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.current_scene = "main menu"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass


func _on_start_button_pressed() -> void:
	print("scene changed")
	get_tree().change_scene_to_file("res://node_2d.tscn")


func _on_shop_button_pressed() -> void:
	get_tree().change_scene_to_file("res://shop.tscn")


func _on_inventory_button_pressed() -> void:
	get_tree().change_scene_to_file("res://inventory.tscn")
