extends Control


func _ready():
	pass

func _on_restart_button_pressed():
	get_tree().reload_current_scene()
	

func set_score(value):
	$Panel/Score.text = "Score : " + str(value)
	
func set_high_score(value):
	$Panel/HighScore.text = "High-Score : " + str(value)


func _on_next_button_pressed():
	get_tree().change_scene_to_file("res://loading_screen3.tscn")


