extends CharacterBody2D

@onready var ray_cast_2d = $RayCast2D
@onready var player = get_parent().find_child("Player")
@onready var progress_bar = $ProgressBar
@onready var win_scene = $"../UILayer/WinScene"
@onready var game_over_scene = $"../UILayer/GameOverScene"
@onready var boss = $"."
@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var animation_player = $AnimationPlayer
@onready var boom = $boom

signal killed

@export var health = 100:
	set(value):
		health = value
		progress_bar.value = value


var direction = Vector2.RIGHT


func _ready():
	
	player.killed.connect(_on_player_killed)


func _process(delta):
	direction = (player.position - global_position).normalized()
	ray_cast_2d.target_position = direction * 100
	
	
	

func take_damage(amount):
	health -= amount
	if health == 50:
		animated_sprite_2d.play("broke")
		animation_player.play("awake")
	elif health <= 0:
		boom.play()
		animated_sprite_2d.play("boom")
		await get_tree().create_timer(1).timeout
		killed.emit()
		queue_free()
		
		

func _on_player_killed():
	await get_tree().create_timer(1.5).timeout
	game_over_scene.visible = true
