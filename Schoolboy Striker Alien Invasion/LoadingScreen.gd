extends Control

@onready var progress_bar = $VBoxContainer/ProgressBar
@onready var loading_text = $VBoxContainer/Label
@export var scene = PackedScene
@onready var player = $Player
@onready var player_spawn_pos = $PlayerSpawnPos


func _ready():
	player.global_position = player_spawn_pos.global_position
	start_loading()

func start_loading():
	
	var timer = get_tree().create_timer(3.0)
	for i in range(101):
		progress_bar.value = i
		loading_text.text = "Loading... %d%" % i
		await get_tree().create_timer(0.03).timeout
	
	# Pindah ke scene selanjutnya
	get_tree().change_scene_to_packed(scene)
