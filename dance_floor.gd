extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	find_child("disco ball").play("move")
	find_child("floor").play("move")
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
