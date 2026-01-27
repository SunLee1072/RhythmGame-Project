class_name Hitbox
extends Area2D

var damage: int
var team: bool
@onready var collider: CollisionShape2D = $Hitbox_Shape
	
func activate(offset: Vector2, size: Vector2, damage_value: int, duration: float):
	collider.position = Vector2(0, 0)
	await(get_tree().create_timer(1.0).timeout)
	
	#set hitbox to position
	collider.position = offset
	collider.shape.extents = size
	damage = damage_value
	collider.set_disabled(false)
	print(collider.is_disabled())
	await(get_tree().create_timer(duration).timeout)
	collider.set_disabled(true)
	print(collider.is_disabled())
	print("success?")
