extends Node2D
class_name NoteSpawner

@export var falling_key_scene: PackedScene
@export var notes_path: NodePath
@export var spawn_x: float = 1200.0
@export var spawn_y: float = 500.0
@export var texture_a: Texture2D
@export var texture_s: Texture2D

@export var approach_time: float = 1.0 # 生成→判定線までの秒数

var chart: Array[Dictionary] = []
var i: int = 0

var notes_node: Node
var music: AudioStreamPlayer2D

func _ready() -> void:
	notes_node = get_node_or_null(notes_path)
	if notes_node == null:
		push_error("NoteSpawner: Notes node not found. Path=" + str(notes_path))

func set_music_player(player: AudioStreamPlayer2D) -> void:
	music = player

func load_chart(new_chart: Array[Dictionary]) -> void:
	chart = new_chart
	i = 0

func _process(_delta: float) -> void:
	if music == null or not music.playing:
		return
	if i >= chart.size():
		return

	var t := music.get_playback_position()

	while i < chart.size():
		var hit_t: float = float(chart[i]["t"])
		var spawn_t: float = hit_t - approach_time

		if t >= spawn_t:
			_spawn_note(chart[i]["key"])
			i += 1
		else:
			break

func _spawn_note(key: StringName) -> void:
	var fk = falling_key_scene.instantiate() as FallingKey
	fk.global_position = Vector2(spawn_x, spawn_y)
	fk.key = key
	fk.sprite_scale = 0.1

	if key == &"A":
		fk.note_texture = texture_a
	elif key == &"S":
		fk.note_texture = texture_s

	notes_node.add_child(fk)
