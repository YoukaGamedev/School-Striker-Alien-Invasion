extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

# Main.gd (or wherever you manage power-ups)
func _on_speed_boost_collected():
	$Player.apply_speed_boost()
