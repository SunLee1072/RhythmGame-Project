extends Node2D

@export var health = 5
@export var team: bool

@onready var hitbox: Hitbox = $Hitbox
@onready var hurtbox: Hurtbox = $Hurtbox


# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	hitbox.team = !self.team

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("atk_act"):
		print("Input!")
		test_atk1()


func take_damage(damage: int):
	health -= damage
	print("health: " + str(health))
	
func _on_hurtbox_area_entered(opponent_hitbox: Area2D) -> void:
	print("Hit")
	if opponent_hitbox.team != self.team:
		take_damage(opponent_hitbox.damage)
	else:
		print("Ally collision, no damage taken")


func test_atk1():
	hitbox.activate(Vector2(50, 38), Vector2(5, 10), 1, 3.0)
	print("attacked!")
