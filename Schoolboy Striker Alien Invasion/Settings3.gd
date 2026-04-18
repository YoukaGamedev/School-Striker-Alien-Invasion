extends Control

@onready var settings_panel = $"." 
@onready var control_settings = $ControlSettings

# Volume sliders
@onready var ui_volume = $MarginContainer/VBoxContainer/UI
@onready var music_volume = $MarginContainer/VBoxContainer/Music
@onready var sfx_volume = $MarginContainer/VBoxContainer/SFX
@onready var ambient_volume = $MarginContainer/VBoxContainer/Ambient
@onready var apply_button: Button = $MarginContainer/VBoxContainer/Apply

# Option button (window mode)
@onready var window_mode_option = $MarginContainer/VBoxContainer/OptionButton2

var selected_window_mode = DisplayServer.WINDOW_MODE_WINDOWED

# =========================
# AUDIO SETTINGS
# =========================
func _set_volume(bus_name: String, value: float):
	var bus = AudioServer.get_bus_index(bus_name)
	
	if value <= 0:
		# 🔇 Mute total
		AudioServer.set_bus_volume_db(bus, -80)
	else:
		# 🎚️ convert 0–100 → 0.0–1.0 → dB
		var linear = value / 100.0
		var db = linear_to_db(linear)
		AudioServer.set_bus_volume_db(bus, db)


func _on_mute_toggled(toggled_on):
	var bus = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(bus, toggled_on)


# =========================
# WINDOW MODE
# =========================
func _on_option_button_2_item_selected(index: int) -> void:
		match index:
			0:
				selected_window_mode = DisplayServer.WINDOW_MODE_WINDOWED
			1:
				selected_window_mode = DisplayServer.WINDOW_MODE_MAXIMIZED
			2:
				selected_window_mode = DisplayServer.WINDOW_MODE_MINIMIZED
			3:
				selected_window_mode = DisplayServer.WINDOW_MODE_FULLSCREEN
			4:
				selected_window_mode = DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
		

func _on_apply_pressed() -> void:
	DisplayServer.window_set_mode(selected_window_mode)

# =========================
# UI CONTROL
# =========================
func _on_back_pressed():
	settings_panel.visible = false


func _on_control_pressed():
	control_settings.visible = true
	settings_panel.visible = true


func _on_reset_pressed():
	settings_panel.visible = true
	
	ui_volume.value = -20
	music_volume.value = -20
	sfx_volume.value = -20
	ambient_volume.value = -20

func _on_ui_value_changed(value: float) -> void:
	_set_volume("UI", value)


func _on_music_value_changed(value: float) -> void:
	_set_volume("Music", value)


func _on_sfx_value_changed(value: float) -> void:
	_set_volume("SFX", value)


func _on_ambient_value_changed(value: float) -> void:
	_set_volume("Ambient", value)
