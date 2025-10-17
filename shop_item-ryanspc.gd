extends TextureRect
var price : int
var parent = get_parent()
var is_skin = false
var is_upgrade = false
var place : int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_price_pressed() -> void:
	if Global.current_balance >= int(price):
		print("purchased")
		Global.current_balance -= price
		if is_skin == true:
			$price.disabled = true
			Global.purchased_skins.append(Skin)
			Global.purchased_skins_id.append(Global.all_skins_id[place])
		if is_upgrade == true:
			if $name.text == "basic_upgrade":
				Global.upgrade_numbers[0] += 1
				Global.num_of_upgrades.append("enlargen")
				print(Global.upgrade_numbers[0])
		
	else:
		print("insufficient funds")
