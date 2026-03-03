extends Node2D
class_name NoteSpawner

@export var falling_key_scene: PackedScene
@export var notes_path: NodePath          # ★ノーツを入れる場所（Mainで使ってたNotesノード）
@export var spawn_x: float = 1200.0
@export var spawn_y: float = 500.0

@export var texture_a: Texture2D
@export var texture_s: Texture2D

@export var bpm: float = 120.0

var chart: Array[Dictionary] = []
var _chart_i: int = 0

@onready var clock = $BeatClock
@onready var notes_node: Node = get_node(notes_path)

func _ready() -> void:
	# ここでは準備だけする（勝手に開始しない）
	clock.beat.connect(_on_beat)

	# notes_node は notes_path が export されてるので ready で取ってOK
	notes_node = get_node(notes_path)

func _build_test_chart() -> void:
	# テスト：8拍、AとSを交互に出す
	for b in range(1, 9):
		var k: StringName = (&"A" if b % 2 == 1 else &"S")
		chart.append({"beat": b, "key": k})

func _on_beat(beat_index: int, beat_time_sec: float) -> void:
	var loop_len := 8
	var loop_beat := ((beat_index - 1) % loop_len) + 1

	while _chart_i < chart.size() and chart[_chart_i]["beat"] == loop_beat:
		var note = chart[_chart_i]
		_spawn_note(note["key"])
		_chart_i += 1

	if _chart_i >= chart.size():
		_chart_i = 0


func _spawn_note(key: StringName) -> void:
	if falling_key_scene == null:
		push_error("falling_key_scene is not set")
		return

	var fk = falling_key_scene.instantiate() as FallingKey
	fk.global_position = Vector2(spawn_x, spawn_y)
	fk.key = key
	fk.sprite_scale = 0.1

	if key == &"A":
		fk.note_texture = texture_a
	elif key == &"S":
		fk.note_texture = texture_s

	notes_node.add_child(fk)
	
func start_from_song() -> void:
	# タイトルで決めたBPMを反映（なければexportのbpmを使う）
	if GameSettings.bpm > 0:
		bpm = float(GameSettings.bpm)

	# チャート初期化
	chart.clear()
	_chart_i = 0
	_build_test_chart()

	# Clock初期化して開始
	clock.set_bpm(bpm)
	clock.start()
