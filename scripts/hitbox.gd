class_name Hitbox
extends Area2D

var damage: int
var team: bool
@onready var collider: CollisionShape2D = $Hitbox_Shape

signal atk_start(anim_name : String)
signal atk_end()
	
func activate(offset: Vector2, size: Vector2, damage_value: int, duration: float):
	
	atk_start.emit("punch 1")
	
	#set hitbox to position
	collider.position = offset
	collider.shape.extents = size
	damage = damage_value
	collider.set_disabled(false)
	await(get_tree().create_timer(duration).timeout)
	collider.set_disabled(true)
	
	atk_end.emit()
