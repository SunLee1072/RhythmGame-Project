extends CharacterBody2D
##

@export var character_speed : float = 80
@export var speed_up : float = 20
@export var slow_down : float = 6

signal flipped(flip : bool)

##
func _ready() -> void:
	pass

##

func move_state() -> void:
	var move_vector : Vector2
	
	move_vector.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	move_vector.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	#print(move_vector)
	
	if move_vector != Vector2.ZERO:
		velocity = velocity.move_toward(move_vector*character_speed, speed_up)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, slow_down)
	

	#tells the hitbox-hurtbox to flip to the correct direction
	if move_vector.x > 0:
		flipped.emit(true)
	elif move_vector.x < 0:
		flipped.emit(false)
	
	move_and_slide()


func _physics_process(_delta: float) -> void:
	move_state()
