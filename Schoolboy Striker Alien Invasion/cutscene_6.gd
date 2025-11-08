extends Node2D

func _ready():
	$cutscene6.play("slide_3")
	await get_tree().create_timer(10.0). timeout
	get_tree().change_scene_to_file("res://LoadingScreen.tscn")
