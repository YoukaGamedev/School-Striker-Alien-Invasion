extends State
class_name ShootState


@export var boss_laser : PackedScene
@onready var timer = $Timer
var direction = Vector2.RIGHT
@onready var mark = $"../../mark"
@onready var shoott = $"../../shoott"


func transition():
	if not raycast.is_colliding():
		if owner.health == 50:
			get_parent().change_state("Follow")
		else:
			get_parent().change_state("Dash")

func enter():
	super.enter()
	timer.start()

func exit():
	super.exit()
	timer.stop()

func _on_timer_timeout():
	mark.play("mark")
	mark.visible = true
	await get_tree().create_timer(0.1).timeout
	mark.visible = false
	shoot()

func shoot():
	var laser = boss_laser.instantiate()
	
	laser.position = global_position
	laser.direction = (player.global_position - global_position).normalized()
	
	get_tree().current_scene.call_deferred("add_child", laser)
	shoott.play()
	
