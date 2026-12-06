class_name PlayerStateRun extends PlayerState



func _init() -> void:
	
	pass




func enter() -> void: 
	#play animation
	print("enter",name)
	pass


func exit () -> void:
	print("exit",name)
	pass



func handled_input (_event : InputEvent) -> PlayerState:
	#handle input
	if _event.is_action_pressed("Jump"):
		return jump
	return next_state



func process(_delta: float) -> PlayerState:
	if player.direction.x == 0:
		return idle
	elif player.direction.y > 0.5:
		return crouch
	return next_state


func physics_process(_delta: float) -> PlayerState:
	if player.is_on_floor()== false:
		return fall
	player.velocity.x= player.direction.x * player.move_speed
	return next_state
