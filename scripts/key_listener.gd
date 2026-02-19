extends Node

@export var notes_path: NodePath
@export var judgement_line_path: NodePath
@export var hit_window_px: float = 30.0
@export var ui_path: NodePath
var ui: CanvasLayer

var notes_node: Node
var judgement_x: float
var judgement_y: float

signal rhythm_action(action: String) 

func _ready() -> void:
	notes_node = get_node(notes_path)
	judgement_x = get_node(judgement_line_path).global_position.x
	ui = get_node(ui_path)


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_P:
			judge(&"A")
			rhythm_action.emit("punch")
		elif event.keycode == KEY_K:
			judge(&"S")
			rhythm_action.emit("kick")

func judge(target_key: StringName) -> void:
	var best_note: FallingKey = null
	var best_dist: float = INF

	for child: Node in notes_node.get_children():
		var note := child as FallingKey
		if note == null:
			continue
		if note.key != target_key:
			continue

		var dist: float = abs(note.global_position.x - judgement_x)
		if dist < best_dist:
			best_dist = dist
			best_note = note

	if best_note != null and best_dist <= hit_window_px:
		print("Great! dist=", best_dist)

		# ★ここ追加：Great判定（まずは全部GreatでOK）
		(ui as CanvasLayer).add_judgement(&"Great!", 8.0)
		
		# Score, Combo
		ScoreManager.on_hit(&"Great")
		
		best_note.queue_free()
	else:
		print("Miss")
		
		ScoreManager.on_miss()
