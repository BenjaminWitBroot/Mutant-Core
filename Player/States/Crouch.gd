class_name PlayerStateCrouch extends PlayerState

@export var deceliration_rate : float = 10


func _init() -> void:
	
	pass




func enter() -> void: 
	#play aimation
	player.collision_stand.disabled = true
	player.collision_crouch.disabled = false
	player.sprite_2d.scale.y = 0.625
	player.sprite_2d.position.y = -15
	print("enter",name)
	pass


func exit () -> void:
	print("exit:",name)
	player.collision_stand.disabled = false
	player.collision_crouch.disabled = true
	player.sprite_2d.scale.y = 1
	player.sprite_2d.position.y = -24
	pass



func handled_input ( _event : InputEvent) -> PlayerState:
	#handle input
	if _event.is_action_pressed("Jump"):
		if player.onewayplatform_ray_cast.is_colliding() == true:
			player.position.y += 4
			return fall
		return jump
	return next_state



func process(_delta: float) -> PlayerState:
	if player.direction.y <=0.5:
		return idle

	return next_state


func physics_process(_delta: float) -> PlayerState:
	player.velocity.x -= player.velocity.x *deceliration_rate * _delta
	return next_state
