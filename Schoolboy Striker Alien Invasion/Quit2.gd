extends Control

@onready var quit = $"."
var menu_scene = preload("res://menu.tscn")

func _on_yes_pressed():
	# Pastikan game tidak dalam keadaan pause
	get_tree().paused = false
	get_tree().change_scene_to_packed(menu_scene)

func _on_no_pressed():
	quit.visible = false
