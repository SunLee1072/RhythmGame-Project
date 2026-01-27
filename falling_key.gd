extends Node2D
class_name FallingKey

@export var key: StringName = &"A"
@export var speed: float = 300.0
@export var note_texture: Texture2D

@export var sprite_scale: float = 0.3  # ★ここ追加

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	if note_texture != null:
		sprite.texture = note_texture
	sprite.scale = Vector2(sprite_scale, sprite_scale)

func _process(delta: float) -> void:
	position.x -= speed * delta
