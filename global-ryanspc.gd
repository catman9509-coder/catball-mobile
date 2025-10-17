extends Node

var save_path = "user://variable.save"
var basic_skin := preload("res://icon.svg")
var all_skins = [basic_skin]
var all_skins_id = ["basic skin"]
var menu_showing = false
var bouncing :bool= false
var leap :bool= false
var last_position: float = 0.0
var bomb_throw = false
var current_scene : String
var current_balance = 3000
var money_in_run = 0
var skins = []
var present_skins = []
var purchased_skins = []
var purchased_skins_id = []
var equipped_skin : String
var enlargened = true
var damage
#player variables
var dead :bool
var player_still : bool = false
var player_return : bool = false
#upgrades
var upgrade_numbers = [0,0,0]
var num_of_upgrades := []
var enlargen_touched : bool
var metal : bool
var metal_touched : bool
var health = 2
var normal_state : bool
var level_change : bool
var current_level : String
var levels := ["valley"]
func _ready():
	pass
func _process(delta):
	if health <= 0:
		get_tree().change_scene_to_file("res://node_2d.tscn")
		health = 2
	if dead:
		get_tree().change_scene_to_file("res://node_2d.tscn")
		health = 2
		dead = false
	if bomb_throw == true:
		bomb_throw = false
	
func save():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(current_balance)
	
func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		file.get_var(current_balance)

	else:
		print("no saved data")
func level_changer():
	var num = randi()% levels.size()
	if level_change:
		current_level = levels[num]
		level_change = false
	
	
