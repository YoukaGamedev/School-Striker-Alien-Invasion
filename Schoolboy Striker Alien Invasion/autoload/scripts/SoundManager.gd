extends Node

# =========================
# AUDIO PLAYERS
# =========================
var ui_player: AudioStreamPlayer
var music_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer
var ambient_player: AudioStreamPlayer

# =========================
# LOAD SOUND
# =========================
var ui_click = preload("res://Efek tembakan, Efek level up, efek ledakan-20241103T043844Z-001/Efek tembakan, Efek level up, efek ledakan/item-pick-up-38258.mp3")
var ui_hover = preload("res://Efek tembakan, Efek level up, efek ledakan-20241103T043844Z-001/Efek tembakan, Efek level up, efek ledakan/retro-laser-1-236669.mp3")

# =========================
# INIT
# =========================
func _ready():
	# UI
	ui_player = AudioStreamPlayer.new()
	ui_player.bus = "UI"
	add_child(ui_player)

	# SFX
	sfx_player = AudioStreamPlayer.new()
	sfx_player.bus = "SFX"
	add_child(sfx_player)

	# Music
	music_player = AudioStreamPlayer.new()
	music_player.bus = "Music"
	add_child(music_player)

	# Ambient
	ambient_player = AudioStreamPlayer.new()
	ambient_player.bus = "Ambient"
	add_child(ambient_player)


# =========================
# PLAY FUNCTIONS
# =========================
func play_ui_click():
	ui_player.stream = ui_click
	ui_player.play()

func play_ui_hover():
	ui_player.stream = ui_hover
	ui_player.play()

func play_sfx(stream: AudioStream):
	sfx_player.stream = stream
	sfx_player.play()

func play_music(stream: AudioStream):
	music_player.stream = stream
	music_player.play()

func play_ambient(stream: AudioStream):
	ambient_player.stream = stream
	ambient_player.play()
