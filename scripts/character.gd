extends Node2D

@export var health = 5
@export var team: bool

@onready var hitbox: Hitbox = $Hitbox
@onready var hurtbox: Hurtbox = $Hurtbox

var flip_atk: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Character -> HitboxHurtbox -> TestCharacter
	var mover = get_parent()
	if mover != null:
		mover = mover.get_parent()

	if mover == null:
		push_error("character.gd: mover is null (could not find TestCharacter)")
		return

	if mover.has_signal("flipped"):
		mover.flipped.connect(_flipped)
	else:
		push_error("character.gd: expected signal 'flipped' on TestCharacter, but not found")

	hitbox.team = !self.team

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
#	if Input.is_action_just_pressed("punch"):
#		print("Input")
#		if find_parent("test character").lock:
#			return
#		test_atk1()
#	if Input.is_action_just_pressed("kick"):
#		print("Input")
#		if find_parent("test character").lock:
#			return
#		test_atk2()
		
func do_attack(action):
	if action == "punch":
		print("Input")
		if find_parent("TestCharacter").lock:
			return
		test_atk1()
	if action == "kick":
		print("Input")
		if find_parent("TestCharacter").lock:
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
