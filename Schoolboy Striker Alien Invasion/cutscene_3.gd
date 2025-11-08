extends Node2D


func _ready():
	$"cutscene 3".play("slide_1")
	await get_tree().create_timer(10.0). timeout
	get_tree().change_scene_to_file("res://cutscene_4.tscn")
