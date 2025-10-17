extends CanvasLayer
var shop_thing : PackedScene = load("res://shop_item.tscn")

var basic_skin := preload("res://icon.svg")
var basic_upgrade := preload("res://icon.svg")
var shop_items =[]
var skins = Global.all_skins
var skins_name = ["basic_skin"]
var upgrades = [basic_upgrade]
var upgrades_name = ["basic_upgrade"]
var deals = []
var deals_name = []
var item_limit = 12


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_skins()
	create_upgrades()
	print(Global.purchased_skins)
	#create_deals()
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	show_current_balance()
	
	
func show_current_balance():
	$current_balance.get_node("Label").text = "money:" + str(Global.current_balance)


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_game_menu.tscn")
func customize(item):
	var item_name = item.get_node("name")
	var item_image = item.get_node("image")
func create_skins():
	for num in item_limit:
		var skin_section = $Control/MarginContainer/ScrollContainer/MarginContainer/VBoxContainer/ScrollContainer/skins
		var new_skin = shop_thing.instantiate()
		var skin = skins[randi() % skins.size()]
		var place = skins.find(skin)
		new_skin.get_node("image").texture = skin
		new_skin.get_node("name").text = skins_name[skins.find(skin)]
		new_skin.is_skin = true
		if skins.find(skin) < 3:
			new_skin.get_node("price").text = str("300")
			new_skin.price = 300
		if skins.find(skin) > 3 and skins.find(skin) < 6:
			new_skin.get_node("price").text = str("400")
			new_skin.price = 400
		if skins.find(skin) > 6:
			new_skin.get_node("price").text = str("300")
			new_skin.price = 600
		
		if skin not in Global.present_skins:
			skin_section.add_child(new_skin)
			Global.present_skins.append(skin)
func create_upgrades():
	var present_items = []
	for num in item_limit:
		var upgrade_section = $Control/MarginContainer/ScrollContainer/MarginContainer/VBoxContainer/ScrollContainer2/upgrades
		var new_upgrade = shop_thing.instantiate()  
		var upgrade = upgrades[randi() % upgrades.size()]
		new_upgrade.get_node("image").texture = upgrade
		new_upgrade.get_node("name").text = upgrades_name[upgrades.find(upgrade)]
		new_upgrade.is_upgrade = true
		if upgrades.find(upgrade) < 3:
			new_upgrade.get_node("price").text = str(300)
			new_upgrade.price = 300
		if upgrades.find(upgrade) > 3 and upgrades.find(upgrade) < 6:
			new_upgrade.get_node("price").text = str(400)
			new_upgrade.price = 400
		if upgrades.find(upgrade) > 6 :
			new_upgrade.get_node("price").text = str(600)
			new_upgrade.price = 600
				
		if upgrade not in present_items:
			upgrade_section.add_child(new_upgrade)
			present_items.append(upgrade)
func create_deals():
	var present_items = []
	for num in item_limit:
		var deal_section = $Control/MarginContainer/ScrollContainer/MarginContainer/VBoxContainer/ScrollContainer3/deals
		var new_deal = shop_thing.instantiate()
		var deal = deals[randi() % deals.size()]
		new_deal.get_node("image").texture = deal
		new_deal.get_node("name").text = deals_name[deals.find(deal)]
		if deals.find(deal) < 3:
			new_deal.get_node("price").text = str(300)
			new_deal.price = 300
		if deals.find(deal) > 3 and deals.find(deal) < 6:
			new_deal.get_node("price").text = str(400)
			new_deal.price = 400
		if deals.find(deal) > 6:
			new_deal.get_node("price").text = str(600)
			new_deal.price = 600
		if deal not in present_items:
			deal_section.add_child(new_deal)
			present_items.append(deal)
			
		
