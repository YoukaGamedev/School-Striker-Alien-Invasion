class_name Player extends CharacterBody2D

signal laser_shot
signal killed
signal collected

var rate_of_fire := 0.20
var hp = 3:
	set(value):
		hp = value
		hud.health = hp
		
@export var max_stamina: float = 100.0:
	set(value):
		max_stamina = value
		stamina_bar.value = value 
		
@onready var player = $"."
@onready var collision_shape_2d = $CollisionShape2D
@onready var stamina_bar = $"../StaminaBar"
@export var stamina_decrease_rate: float = 20.0# Amount of stamina used per second when moving
@export var stamina_recovery_rate: float = 25.0 # Amount of stamina recovered per second when not moving
@export var boosted_speed: float = 600
@export var boost_duration: float = 5.0
@export var normal_speed: float = 300
@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var mark = $mark
@onready var boom = $Boom
@onready var hearth = $Hearth
@onready var power = $power
@onready var shoott = $shoot
@onready var animation_player = $AnimationPlayer

@export var double_duration: float = 5.0

var is_double: bool = false

var is_boosted: bool = false

var laser = preload("res://laser.tscn")

func _ready():
	speed = normal_speed
	laser = laser_scene
	
	


@onready var hud = $"../UILayer/HUD"
var DOUBLE_LASER = preload("res://double_laser.tscn")
var laser_scene = preload("res://laser.tscn")
@export var speed = 300
@onready var muzzle = $Muzzle
var shoot_cd := false

func _process(delta):
	max_stamina = clamp(max_stamina, 0, max_stamina)


func _physics_process(delta):
	
	if Input.is_action_just_pressed("shoot"):
		if !shoot_cd:
			shoot_cd = true
			shoot()
			await get_tree().create_timer(rate_of_fire).timeout
			shoot_cd = false
	
	
	var input_vector = Vector2(
		Input.get_action_strength("right") - Input.get_action_strength("left"),
		Input.get_action_strength("down") - Input.get_action_strength("up")
	).normalized()
	
	if Input.is_action_just_pressed("down"):
		animated_sprite_2d.play("down")
	
	if Input.is_action_just_pressed("up"):
		animated_sprite_2d.play("up")
	global_position = global_position.clamp(Vector2.ZERO, get_viewport_rect().size)
	
	
	velocity = input_vector * speed
	
	if max_stamina > 0:
		move_and_slide()
	elif max_stamina < 0:
		recover_stamina(delta)

		
	if input_vector != Vector2.ZERO:
		decrease_stamina(delta)
	else:
		recover_stamina(delta)


func shoot():
	shoott.play()
	mark.play("mark")
	laser_shot.emit(laser, muzzle.global_position)
	

func die():
	animated_sprite_2d.play("boom")
	boom.play()
	await get_tree().create_timer(0.1).timeout
	killed.emit()
	animation_player.play("die")
	player.visible = false
	
	

func take_damage(amount):
	hp -= amount
	if hp <= 0:
		die()




func decrease_stamina(delta: float) -> void:
	# Reduce stamina based on the decrease rate
	max_stamina -= stamina_decrease_rate * delta

func recover_stamina(delta: float) -> void:
	# Increase stamina based on the recovery rate
	max_stamina += stamina_recovery_rate * delta
	
	

func apply_speed_boost():
	if !is_boosted:
		speed = boosted_speed
		is_boosted = true
		await get_tree().create_timer(boost_duration).timeout
		reset_speed()

func apply_heart():
	hp += 1

func apply_double_blast():
	if !is_double:
		laser = DOUBLE_LASER
		is_double = true
		await get_tree().create_timer(double_duration).timeout
		reset_double()

func reset_speed():
	speed = normal_speed
	is_boosted = false

func reset_double():
	laser = laser_scene
	is_double = false

func powerup():
	power.play()
	apply_speed_boost()

func double_blast():
	power.play()
	apply_double_blast()

func heart():
	hearth.play()
	apply_heart()
