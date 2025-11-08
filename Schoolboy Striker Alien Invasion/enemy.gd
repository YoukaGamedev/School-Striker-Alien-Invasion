class_name Enemy extends Area2D



signal killed(points)
@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var animated_sprite_2d_2 = $AnimatedSprite2D2
@onready var boom = $boom


@export var speed = 150
@export var hp = 1
@export var points = 100
@export var damage = 1



func _process(delta):
	global_position.x += -speed * delta

func die():
	$Sprite2D.visible = false
	boom.play()
	animated_sprite_2d.play("boom")
	await get_tree().create_timer(0.3).timeout
	queue_free()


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
	await get_tree().create_timer(0.1).timeout
	if hp == 10:
		animated_sprite_2d_2.play("strong")
	elif hp == 7:
		animated_sprite_2d_2.play("semi")
	elif hp == 3:
		animated_sprite_2d_2.play("broke")
	elif hp <= 0:
		killed.emit(points)
		die()
