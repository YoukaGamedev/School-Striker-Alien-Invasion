extends Control

@onready var animation_player = $AnimationPlayer

func _ready():
	$AnimationPlayer.play("Fade In")
	await get_tree().create_timer(3.0).timeout
	$AnimationPlayer.play("Fade Out")
	await get_tree().create_timer(3.0).timeout
	get_tree().change_scene_to_file("res://intro2.tscn")

func _input(event):
	if event.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://intro2.tscn")
