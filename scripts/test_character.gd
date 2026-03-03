extends CharacterBody2D
##

@export var character_speed : float = 120
@export var speed_up : float = 20
@export var slow_down : float = 6

@onready var animator = $AnimatedSprite2D

signal flipped(flip : bool)
var flip = false

#prevents the player from inputting new actions while already doing something
var lock = false
var dancing = false

##
func _ready() -> void:
	find_child("Hitbox").atk_start.connect(_atk_start)
	find_child("Hitbox").atk_end.connect(_atk_end)

##

func move_state() -> void:
	if lock:
		return
	
	var move_vector : Vector2
	
	move_vector.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	move_vector.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	
	#print(move_vector)
	
	if move_vector != Vector2.ZERO:
		velocity = velocity.move_toward(move_vector*character_speed, speed_up)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, slow_down)
	

	#tells the hitbox-hurtbox to flip to the correct direction
	if move_vector.x < 0:
		flip = true
		flipped.emit(flip)
	elif move_vector.x > 0:
		flip = false
		flipped.emit(flip)
	
	move_and_slide()
	
#animates movement
func animate_move() -> void:
	if lock:
		return
	animator.flip_h = flip
	if Input.is_action_pressed("right") or Input.is_action_pressed("left"):
		animator.play("walk")
	else:
		animator.play("idle 2")
		
func dance():
	if Input.is_action_just_pressed("dance"):
		print("dance button pressed")
		if !lock:
			lock = true
			dancing = true
			animator.play("dance")
			print("dancing!")
		elif lock && dancing:
			lock = false
			dancing  = false
			animator.play("idle 2")
		
		

func _atk_start(anim_name):
	lock = true
	animator.play(anim_name)

func _atk_end():
	lock = false
	animator.play("idle 2")

func _physics_process(_delta: float) -> void:
	dance()
	move_state()
	animate_move()
