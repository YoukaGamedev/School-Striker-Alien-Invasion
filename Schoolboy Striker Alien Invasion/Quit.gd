extends Control
@onready var quit = $"."

func _on_yes_pressed():
	get_tree().quit()

func _on_no_pressed():
	quit.visible = false
