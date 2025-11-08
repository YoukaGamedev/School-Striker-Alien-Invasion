extends Area2D

signal collected

@export var speed = 150
var player

func _ready():
	player = find_parent("Game").find_child("Player") 

func _process(delta):
	global_position.x += -speed * delta


func _on_body_entered(body):
	if body.name == "Player":
		player.double_blast()
		queue_free()
