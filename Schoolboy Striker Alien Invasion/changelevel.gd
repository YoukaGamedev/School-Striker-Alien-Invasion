extends Control

@onready var quit = $"."
var level = preload("res://level.tscn")

func _on_yes_pressed():
	# Pastikan game tidak dalam keadaan pause
	get_tree().paused = false
	get_tree().change_scene_to_packed(level)

func _on_no_pressed():
	quit.visible = false
