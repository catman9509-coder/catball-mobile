extends TextureRect
var equipped = false
var place
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	pass
	if equipped == false:
		$equip_button.text = "equip"
	if equipped == true:
		$equip_button.text = "equipped"
		if Global.purchased_skins_id[place] == "basic skin":
			print("working")



func _on_equip_button_pressed() -> void:
	equipped = not equipped
