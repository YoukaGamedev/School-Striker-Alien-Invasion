extends Node2D




@export var enemy_scenes : Array [PackedScene] = []
@export var powerup_scenes : Array [PackedScene] = []
@onready var laser_container = $LaserContainer
@onready var player_spawn_pos = $PlayerSpawnPos
@onready var enemy_spawner_timer = $EnemySpawnerTimer
@onready var enemy_container = $EnemyContainer
@onready var hud = $UILayer/HUD
@onready var game_over_scene = $UILayer/GameOverScene
@onready var win_scene = $UILayer/WinScene
@onready var powerup_container = $PowerupContainer
@onready var power_spawner_timer = $PowerSpawnerTimer
@onready var win_scene_2 = $UILayer/WinScene2

@onready var yye = $yye

@onready var powerup = preload("res://powerup.tscn")

@onready var pause_menu = $UILayer/PauseMenu as PauseMenu


var player = false
var score := 0:
	set(value):
		score = value
		hud.score = score
var high_score

func _ready():
	
	get_tree().paused = false
	pause_menu.hide()
	
	var save_file = FileAccess.open("user://save.data", FileAccess.READ)
	if save_file != null:
		high_score = save_file.get_32()
	else:
		high_score = 0
		save_game()
	
	
	score = 0
	var player = get_tree().get_first_node_in_group("player")
	assert(player!=null)
	player.global_position = player_spawn_pos.global_position
	player.laser_shot.connect(_on_player_laser_shot)
	player.killed.connect(_on_player_killed)

func save_game():
	var save_file = FileAccess.open("user://save.data", FileAccess.WRITE)
	save_file.store_32(high_score)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"): 
		toggle_pause()
		get_tree().root.set_input_as_handled()
	elif event.is_action_pressed("toggle_fullscreen"):
		toggle_fullscreen()
		get_tree().root.set_input_as_handled()

func toggle_pause() -> void:
	var tree := get_tree()
	tree.paused = not tree.paused
	if tree.paused:
		pause_menu.open()
	else:
		pause_menu.close()

func toggle_fullscreen() -> void:
	var mode := DisplayServer.window_get_mode()
	if mode == DisplayServer.WINDOW_MODE_FULLSCREEN or \
			mode == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
		
	if score >= 30000:
		enemy_container.visible = false
		win_scene_2.set_score(score)
		win_scene_2.set_high_score(high_score)
		save_game()
		await get_tree().create_timer(0.5).timeout
		yye.play()
		win_scene_2.visible = true
		
	
		

func _on_player_laser_shot(laser, location):
	var l = laser.instantiate()
	l.global_position = location
	laser_container.add_child(l)


func _on_enemy_spawner_timer_timeout():
	var e = enemy_scenes.pick_random().instantiate()
	e.global_position = Vector2(1160, randf_range(50, 600))
	e.killed.connect(_on_enemy_killed)
	enemy_container.add_child(e)
	
	

func _on_enemy_killed(points):
	score += points
	if score > high_score:
		high_score = score


func _on_player_killed():
	game_over_scene.set_score(score)
	game_over_scene.set_high_score(high_score)
	save_game()
	await get_tree().create_timer(0.5).timeout
	game_over_scene.visible = true
	AudioServer.is_bus_mute(0)




func _on_power_spawner_timer_timeout():
	var e = powerup_scenes.pick_random().instantiate()
	e.global_position = Vector2(1160, randf_range(50, 600))
	powerup_container.add_child(e)
	await get_tree().create_timer(10).timeout


