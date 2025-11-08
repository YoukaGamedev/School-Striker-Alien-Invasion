extends State
class_name DashState

@onready var timer = $Timer
@onready var animation_player = $"../../AnimationPlayer"



func transition():
	if raycast.is_colliding():
		get_parent().change_state("Shoot")
		

func dash():
	pass


func _on_timer_timeout():
	dash()
	

func enter():
	super.enter()
	timer.start()

func exit():
	super.exit()
	timer.stop()



