class_name EnemyArcher extends Area2D


signal laser_shot
signal killed(points)

var rate_of_fire := 5.0
var instance
var laser_scene = preload("res://enemy_laser.tscn")
@onready var muzzle = $EnemyMuzzle
@onready var timer = $Timer
@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var animated_sprite_2 = $AnimatedSprite2D
@onready var animated_sprite_2d_2 = $AnimatedSprite2D2
@onready var mark = $mark
@onready var boom = $boom
@onready var shoott = $shoott

@export var speed = 150
@export var hp = 1
@export var points = 100
@export var damage = 1

var shoot_cd := false



func _ready():
	animated_sprite_2d_2.play("entry")
	await get_tree().create_timer(1).timeout
	animated_sprite_2d_2.play("fire")


func _process(delta):
	if !shoot_cd:
			shoot_cd = true
			shoot()
			await get_tree().create_timer(rate_of_fire). timeout
			shoot_cd = false

	
	
	global_position.x += -speed * delta

func die():
	$AnimatedSprite2D2.visible = false
	boom.play()
	animated_sprite_2d.play("boom")
	await get_tree().create_timer(0.3).timeout
	queue_free()

func shoot():
	shoott.play()
	instance = laser_scene.instantiate()
	instance.position = muzzle.global_position
	get_parent().add_child(instance)

	
	

func _on_body_entered(body):
	if body is Player:
		boom.play()
		animated_sprite_2d.play("boom")
		await get_tree().create_timer(0.3).timeout
		body.take_damage(damage)
		queue_free()


func _on_visible_on_screen_notifier_2d_screen_exited():
	die()
	
	
func take_damage(amount):
	hp -= amount
	if hp <= 0:
		killed.emit(points)
		die()


func _on_timer_timeout():
	mark.play("mark")
	mark.visible = true
	await get_tree().create_timer(0.1).timeout
	mark.visible = false
	shoot()
	


func _on_player_detector_body_entered(body):
	if timer.is_stopped():
		timer.start()
