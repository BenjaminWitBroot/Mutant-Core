class_name Nova extends CharacterBody2D

#region /// exporVar
@export var move_speed: float = 150
#endregion

#region /// on ready variables
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_stand: CollisionShape2D = $CollisionStand
@onready var collision_crouch: CollisionShape2D = $CollisionCrouch
@onready var onewayplatform_ray_cast: RayCast2D = $"onewayplatform RayCast"

#endregion


#region /// state machine variables
var states : Array[PlayerState]
var current_state: PlayerState : 
	get : return states.front()
var previous_state: PlayerState:
	get: return states [1]
#endregion

#region /// standerd variables
var direction: Vector2 = Vector2.ZERO
var grivity: float = 980
#endregion



func  _ready()-> void:
	initialize_state()
	pass

func _unhandled_input(event: InputEvent) -> void:
	change_state(current_state.handled_input(event))


func _process(_delta: float) -> void:
	up_direction()
	change_state(current_state.process(_delta))
	pass


func _physics_process(_delta: float) -> void:
	velocity.y += grivity * _delta
	move_and_slide()
	change_state(current_state.physics_process(_delta))
	pass


func initialize_state() -> void:
	states = []
	#gather all states
	for c in $States.get_children():
		pass
		if c is PlayerState:
			states.append(c)
			c.player = self
			pass
	if states.size() ==0:
		return
		
	#initialize all states
	for state in states:
		state._init()
	#set first state
	change_state(current_state)
	current_state.enter()
	$Label.text = current_state.name
	pass




func change_state(new_state:PlayerState) -> void:
	if new_state == null:
		return
	elif new_state == current_state:
		return
	
	if current_state:
		current_state.exit()
	
	states.push_front(new_state)
	current_state.enter()
	states.resize(3)
	$Label.text = current_state.name
	pass



func up_direction() -> void:
	#var prev_direction: Vector2 = direction
	
	direction = Input.get_vector("Left","Right","Up","Down")
	
	#new directions
	pass
