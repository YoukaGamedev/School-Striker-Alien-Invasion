extends Area2D


@onready var mark = $mark

@export var speed = 600
@export var damage = 1
@onready var enemy_laser = $"."

func _physics_process(delta):
	global_position.x += speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()


func _on_area_entered(area):
	area.take_damage(damage)
	mark.play("mark")
	$Sprite2D.visible = false
	await get_tree().create_timer(0.1).timeout
	queue_free()
		


func _on_body_entered(body):
	if body.name == "Boss":
		body.take_damage(damage)
		mark.play("mark")
		$Sprite2D.visible = false
		await get_tree().create_timer(0.1).timeout
		queue_free()
