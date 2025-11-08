extends Control
@onready var v_box_container = $"../MarginContainer/VBoxContainer"
@onready var credit = $"."
@onready var margin_container = $"../../MarginContainer"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_back_pressed():
	v_box_container.visible = true
	credit.visible = false
	
