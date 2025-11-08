extends Control
class_name PauseMenu
@onready var pause_menu = $"."
@onready var settings_2 = $"../Settings2"
@onready var control_settings = $"../ControlSettings"
@onready var quit = $Quit

@onready var settings = $Settings

var load = preload("res://level.tscn")
func _ready() -> void:
	hide()
	process_mode = Node.PROCESS_MODE_ALWAYS

func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("quit"): 
		resume_game()
		get_tree().root.set_input_as_handled()

func open() -> void:
	show()

func close() -> void:
	hide()

func resume_game() -> void:
	var tree = get_tree()
	tree.paused = false
	close()

func _on_quit_pressed() -> void:
	quit.visible = true
	

func _on_options_pressed() -> void:
	settings.visible = true


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()

func _on_resume_pressed() -> void:
	resume_game()



