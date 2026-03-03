class_name Hitbox
extends Area2D

var damage: int = 1
var team: bool
@onready var collider: CollisionShape2D = $Hitbox_Shape

signal atk_start(anim_name : String)
signal atk_end()

func punch(damage_mod: bool, duration: float, flip: bool):
	if(damage_mod):
		atk_start.emit("punch 2")
		damage = 2
	else:
		atk_start.emit("punch 1")
		damage = 1
	
	#set hitbox to position
	if(flip):
		collider.position = Vector2(-25, 0)
	else:
		collider.position = Vector2(25, 0)
	collider.shape.extents = Vector2(5, 5)
	collider.set_disabled(false)
	await(get_tree().create_timer(duration).timeout)
	collider.set_disabled(true)
	
	atk_end.emit()
	
func kick(damage_mod: bool, duration: float, flip: bool):
	if(damage_mod):
		atk_start.emit("kick 2")
		damage = 2
	else:
		atk_start.emit("kick 1")
		damage = 1
	
	#set hitbox to position
	if(flip):
		collider.position = Vector2(-25, 0)
	else:
		collider.position = Vector2(25, 0)
	collider.shape.extents = Vector2(5, 5)
	collider.set_disabled(false)
	await(get_tree().create_timer(duration).timeout)
	collider.set_disabled(true)
	
	atk_end.emit()
	
