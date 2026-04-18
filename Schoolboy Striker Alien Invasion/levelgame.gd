extends Control

@onready var margin_container: MarginContainer = $"../MarginContainer"
@onready var level: Control = $"."

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	
func _on_level_1_pressed():
	get_tree().change_scene_to_file("res://cutscene_1.tscn")

func _on_level_2_pressed():
	get_tree().change_scene_to_file("res://loading_screen2.tscn")


func _on_level_4_pressed():
	get_tree().change_scene_to_file("res://loading_screen.tscn")


func _on_back_pressed() -> void:
	level.visible = false
	margin_container.visible = true
