extends State
class_name IdleState


func transition():
	if raycast.is_colliding():
		get_parent().change_state("Shoot")
