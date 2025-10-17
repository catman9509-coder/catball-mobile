extends Node2D
var coin_scene : PackedScene = load("res://coin.tscn")
var fruit_scene : PackedScene = load("res://fruit.tscn")
var bomber_scene : PackedScene = load("res://bomber.tscn")
var tower_scene : PackedScene = load("res://node_a_2d.tscn")
var shooter_scene : PackedScene = load("res://shooter.tscn")
var pusher_scene : PackedScene = load("res://character_body_2d.tscn")
var enemy_types := [pusher_scene, bomber_scene, shooter_scene]
var obstacle_types := [fruit_scene, tower_scene]
var item_types := [coin_scene]
var items : Array
var obstacles : Array
var enemies : Array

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


var ground_curtailer = 4
func _ready():
	$obstacle_timer.start()
	$enemy_timer.start()
	print("timer started")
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
# moving fixtures 
	$player.position.x += speed
	$Camera2D.position.x += speed
	$borders.position.x += speed
# moving ground
	if $Camera2D.position.x - $ground.position.x > screen_size.x * 1.5:
		$ground.position.x += screen_size.x / ground_curtailer
# new variables
	screen_size = get_window().size
	ground_height = $ground.get_node("Sprite2D").texture. get_height()
func show_score():
	$ui.get_node("Label").text = "score: " + str(score / harsh_curtailment)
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
	var item_class = item_types[randi() % item_types.size()]
	var max_items = 6
	for i in range(randi() % max_items ):
		var item = item_class.instantiate()
		var item_height = item.get_node("Sprite2D").texture.get_height()
		var item_scale = item.scale
		var item_x : int = screen_size.x + score + randi_range(100, 600)
		var item_y : int = screen_size.y - ground_height - (item_height * item_scale.y / 2)
		add_obs(item, item_x, item_y)
		obstacle_deletion_insurance(item)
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
	if obs.position.x > score + screen_size.x + 501:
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
	if difficulty == 2:
		$obstacle_timer.wait_time = 2.0
		$obstacle_timer.start()
		$item_timer.wait_time = 2.0
		$item_timer.start()
	if difficulty == 3:
		$obstacle_timer.wait_time = 1.0
		$obstacle_timer.start()
		$item_timer.wait_time = 1.0
		$item_timer.start()
	if difficulty == 4:
		$obstacle_timer.wait_time = 0.5
		$obstacle_timer.start()
		$item_timer.wait_time = 0.5
		$item_timer.start()
	
func _on_obs_timer_timeout() -> void:
	for obs in obstacles:
		obstacles.erase(obs )

func _on_obstacle_timer_timeout() -> void:
	obstacle_generator()


func _on_enemy_timer_timeout() -> void:
	enemy_generator()


func _on_item_timer_timeout() -> void:
	item_generator()
