extends Node2D


func _ready():
	$cutscene2.play("slide_2")
	await get_tree().create_timer(10.0). timeout
	get_tree().change_scene_to_file("res://cutscene_3.tscn")
