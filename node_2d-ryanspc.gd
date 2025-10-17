extends Node2D

var coin_scene : PackedScene = load("res://coin.tscn")
var fruit_scene : PackedScene = load("res://fruit.tscn")
var bomber_scene : PackedScene = load("res://bomber.tscn")
var tower_scene : PackedScene = load("res://node_a_2d.tscn")
var shooter_scene : PackedScene = load("res://shooter.tscn")
var pusher_scene : PackedScene = load("res://character_body_2d.tscn")
var enlarge_scene : PackedScene = load("res://enlargen_upgrade.tscn")
var spike_trap_scene : PackedScene = load("res://spike_trap.tscn")
var enemy_types := []
var obstacle_types := []
var item_types := []
var items : Array
var obstacles : Array
var enemies : Array
#valley variables
var valley_enemy_types := [pusher_scene, bomber_scene, shooter_scene]
var valley_item_types := [enlarge_scene]
var valley_obstacle_types := [fruit_scene, tower_scene]
#jungle variable
var jungle_enemy_types = []
var jungle_item_types = []
var jungle_obstacle_types = []
#city variable
var city_enemy_types = []
var city_item_types = []
var city_obstacle_types = []

#level variables
var terrain_seperator :PackedScene = load("res://level_seperator.tscn")
var screen_size : Vector2i
var ground_height : int
var obs
var score: int
var curtailment = 2
var limiter = 100
var speed = 8
var last_obs = "borders/player_borderer"
var difficulty
var obs_x
var spawning
var true_score = 1
var harsh_curtailment = 10
var last_item_x = 0
var player_y
# level 
var current_level = Global.current_level


var ground_curtailer = 4
func _ready():
	print("timer started")
	Global.level_change = true
	Global.level_changer()
	$terrain_timer.wait_time = 10.0
	$terrain_timer.start()
	$obstacle_timer.start()
	$enemy_timer.start()
	$coin_timer.start()
	scenary_changer()
	print(item_types)
	player_y = $player.position.y
	
	
func _process(_delta):

# working functions
	score += speed
	true_score += speed
	difficulty = 1
	if $obstacle_timer.wait_time == 0:
		obstacle_generator()
	if $enemy_timer.wait_time == 0:
		enemy_generator()
	show_score()
	score_check()
	scenary_changer()
		
# level changing

		
# moving fixtures 
	$player_standard_position.position.x += speed
	$player_travel_limit.position.x += speed
	$player.position.x += speed
	$Camera2D.position.x += speed
	$borders.position.x += speed
# moving ground
	if $Camera2D.position.x - $ground.position.x > screen_size.x * 1.5:
		$ground.position.x += screen_size.x / ground_curtailer
	#if $player.position.x > $borders/player_border.position.x + 1000:
		#$player.velocity.x - -400
	if $player.position.x >= $player_travel_limit.position.x:
		Global.player_return = true
	if $player.position.x <= $player_standard_position.position.x:
		Global.player_still = true


			
# new variables
	screen_size = get_window().size
	ground_height = $ground.get_node("Sprite2D").texture. get_height()
	
	if $Camera2D.position.x - $ground.position.x> screen_size.x * 1.5:
		$ground.position.x += screen_size.x / ground_curtailer
func show_score():
	$ui.get_node("Label").text = "score: " + str(score / harsh_curtailment)
# camera movement
	
# 
# 0bstacles and enemys

func obstacle_generator():
		var obs_type = obstacle_types[randi() % obstacle_types.size()]
		var max_obs = difficulty + 1
		for i in range(randi() % max_obs + 1):
			var obs = obs_type.instantiate()
			var obs_height = obs.get_node("Sprite2D").texture.get_height()
			var obs_scale = obs.scale
			var obs_x : int = screen_size.x + score + randi_range(100,600)
			var obs_y : int = screen_size.y - ground_height - (obs_height * obs_scale.y / 2) - 300
			last_obs = obs
			add_obs(obs, obs_x, obs_y)
			obstacle_deletion_insurance(obs)
			$obs_timer.start()
			timer_starter()

func enemy_generator():
	var ene_type = enemy_types[randi() % enemy_types.size()]
	var max_enemies = difficulty
	for i in range(randi() % max_enemies + 1):
		var enemy = ene_type.instantiate()
		var enemy_height = enemy.get_node("Sprite2D").texture.get_height()
		var enemy_scale = enemy.scale
		var enemy_x : int = screen_size.x + score + randi_range(100, 600)
		var enemy_y : int = screen_size.y - ground_height - (enemy_height * enemy_scale.y / 2) -300
		add_obs(enemy, enemy_x, enemy_y)
		obstacle_deletion_insurance(enemy)
		timer_starter()

func item_generator():
	var item_class = item_types[0] 
	var max_items = 1
	for i in range(randi()% max_items + 1):
		var item = item_class.instantiate()
		var item_height = item.get_node("Sprite2D").texture.get_height()
		var item_scale = item.scale
		var item_x : int = screen_size.x + score + randi_range(100, 600)
		var item_y : int = screen_size.y - ground_height * 2.5 - (item_height * item_scale.y)
		add_obs(item, item_x, item_y)
		obstacle_deletion_insurance(item)
		timer_starter() 
func coin_generator():
	var distance = 0
	var max_coins = 20
	var altitude = [200, 400, 600]
	var altitude_determiner = randi() % altitude.size() 
	for i in range(randi()% max_coins):
		var coin = coin_scene.instantiate()
		var coin_height = coin.get_node("Sprite2D").texture.get_height()
		var coin_scale = coin.scale
		var coin_x : int = screen_size.x + score + distance
		var coin_y : int = screen_size.y - ground_height - (coin_height * coin_scale.y) - altitude[altitude_determiner]
		distance += 60
		add_obs(coin, coin_x, coin_y)
		obstacle_deletion_insurance(coin)
		timer_starter()
	
			

func add_obs(obs, x, y):
	if obs.has_method("obstacle"):
		obs.position = Vector2(x,y)
		add_child(obs)
		add_to_group("obses")
		print("added to obses" + "obs " + str(obs.position.x) + "player" + str($player.position.x))
		obstacles.append(obs)
	if obs.has_method("enemy"):
		obs.position = Vector2(x,y)
		add_child(obs)
		print("added to enemies")
		enemies.append(obs)
	
# obstacle functions
func obstacle_deletion(obs):
	obs.queue_free()
	if obs.has_method("obstacle"):
		obstacles.erase(obs)
	if obs.has_method("enemy"):
		enemies.erase(obs)

		
		

func obstacle_deletion_insurance(obs):
	if obs.position.x < $ground.position.x - 1000:
		obstacle_deletion(obs)





func _on_enemy_border_body_entered(body: Node2D) -> void:
	if body.has_method("pusher"):
		body.position.x += speed
		body.velocity.x += 2000
func score_check():
	var score = score
	
	if score == 1000:
		speed += 2
		difficulty = 1
		print(difficulty)
		
	if score == 20000:
		speed += 4
		difficulty = 2
		print(difficulty)
	if score == 40000:
		speed += 8
		difficulty = 3
		print(difficulty)

	if score == 100000:
		speed += 10
		difficulty = 4
		print(difficulty)




# timer functions
		
func timer_starter():
	if difficulty == 1:
		$enemy_timer.wait_time = 3.0
		$enemy_timer.start()
		$obstacle_timer.wait_time = 3.0
		$obstacle_timer.start()
		$item_timer.wait_time = 3.0
		$item_timer.start()
		$coin_timer.wait_time = randi_range(1.0, 3.0)
		$coin_timer.start()
		
	if difficulty == 2:
		$obstacle_timer.wait_time = 2.0
		$obstacle_timer.start()
		$item_timer.wait_time = 2.0
		$item_timer.start()
		$coin_timer.wait_time = randi_range(1.0, 2.0)
		$coin_timer.start()
	if difficulty == 3:
		$obstacle_timer.wait_time = 1.0
		$obstacle_timer.start()
		$item_timer.wait_time = 1.0
		$item_timer.start()
		$coin_timer.wait_time = 1.0
		$coin_timer.start()
	if difficulty == 4:
		$obstacle_timer.wait_time = 0.5
		$obstacle_timer.start()
		$item_timer.wait_time = 0.5
		$item_timer.start()
		$coin_timer.wait_time = 0.3
		$coin_timer.start()
	
func _on_obs_timer_timeout() -> void:
	for obs in obstacles:
		obstacles.erase(obs )

func _on_obstacle_timer_timeout() -> void:
	obstacle_generator()


func _on_enemy_timer_timeout() -> void:
	enemy_generator()


func _on_item_timer_timeout() -> void:
	item_generator()
	


func _on_terrain_timer_timeout() -> void:
	var level_seperator = terrain_seperator.instantiate()
	level_seperator.position.x = screen_size.x + score + 200
	level_seperator.position.y = screen_size.y - (screen_size.y)
	add_child(level_seperator)
	obstacle_deletion_insurance(level_seperator)
	$terrain_timer.wait_time = randi_range(60.0, 120.0)
	$terrain_timer.start()

	
	
	


func _on_coin_timer_timeout() -> void:
	coin_generator()
func scenary_changer():
	match current_level:
		"valley":
			enemy_types = valley_enemy_types
			item_types = valley_item_types
			obstacle_types = valley_obstacle_types
		"city":
			enemy_types = city_enemy_types
			item_types = city_item_types
			obstacle_types = city_obstacle_types
		"jungle":
			enemy_types = jungle_enemy_types
			item_types = jungle_item_types
			obstacle_types = jungle_obstacle_types
		_:
			enemy_types = valley_enemy_types
			item_types = valley_item_types
			obstacle_types = valley_obstacle_types
