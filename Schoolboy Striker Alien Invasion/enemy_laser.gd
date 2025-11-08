extends Area2D


@export var speed = 600
@export var damage = 1
@export var hp = 1
@onready var mark = $mark

func _physics_process(delta):
	global_position.x += -speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()

func die():
	queue_free()

func take_damage(amount):
	hp -= amount
	if hp <= 0:
		die()

func _on_body_entered(body):
	if body is Player:
		mark.play("mark")
		$AnimatedSprite2D.visible = false
		await get_tree().create_timer(0.1).timeout
		mark.visible = false
		body.take_damage(damage)
		queue_free()
