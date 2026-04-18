# menu.gd
extends Control

@onready var menu = $"."
@onready var settings = $Settings
@onready var margin_container = $MarginContainer
@onready var quit = $Quit
@onready var v_box_container = $MarginContainer/VBoxContainer
@onready var label = $Label
@onready var control_settings = $ControlSettings
@onready var level = $Level

func _ready():
	_connect_all_buttons(self)
	get_tree().paused = false
	
	settings.visible = false
	quit.visible = false
	v_box_container.visible = true
	
	process_mode = Node.PROCESS_MODE_ALWAYS

func _on_play_pressed():
	level.visible = true
	margin_container.visible = false
	
func _on_quit_pressed():
	quit.visible = true
	
func _on_options_pressed():
	settings.visible = true
	margin_container.visible = true

func _connect_all_buttons(node):
	for child in node.get_children():
		
		# Kalau Button → connect klik
		if child is Button:
			child.pressed.connect(_on_any_button_pressed)
			child.mouse_entered.connect(_on_any_hover)
			#child.mouse_exited.connect(_on_any_hover)
		
		# Recursive (cek anak lagi)
		_connect_all_buttons(child)

func _on_any_button_pressed():
	SoundManager.play_ui_click()

func _on_any_hover():
	SoundManager.play_ui_hover()
