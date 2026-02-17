extends Node2D

@export var health = 5
@export var team: bool

@onready var hitbox: Hitbox = $Hitbox
@onready var hurtbox: Hurtbox = $Hurtbox

var flip_atk: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	#links the flip signal from the player's rigidbody to flip the orientation of hitboxes
	find_parent("test character").flipped.connect(_flipped)
	hitbox.team = !self.team

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("punch"):
		print("Input")
		if find_parent("test character").lock:
			return
		test_atk1()
	if Input.is_action_just_pressed("kick"):
		print("Input")
		if find_parent("test character").lock:
			return
		test_atk2()
	

#sets the flip_atk bool to the proper orientation based on movement
func _flipped(flip):
	var flipstate = flip_atk
	flip_atk = flip
	if flip_atk != flipstate:
		print("you have turned around")


func take_damage(damage: int):
	health -= damage
	print("health: " + str(health))
	
func _on_hurtbox_area_entered(opponent_hitbox: Hitbox) -> void:
	print("Hit")
	if opponent_hitbox.team != self.team:
		take_damage(opponent_hitbox.damage)
	else:
		print("Ally collision, no damage taken")


func test_atk1():
	hitbox.punch(false, 0.6, flip_atk)
		
func test_atk2():
	hitbox.kick(false, 0.6, flip_atk)
