extends Node
class_name BeatClock

signal beat(beat_index: int, beat_time_sec: float)

@export var bpm: float = 120.0

var _spb: float
var _time: float = 0.0
var _beat_index: int = 0
var _running: bool = false

func _ready():
	_recalc()

func _recalc():
	_spb = 60.0 / bpm

func set_bpm(new_bpm: float) -> void:
	bpm = max(1.0, new_bpm)
	_recalc()

func start() -> void:
	_time = 0.0
	_beat_index = 0
	_running = true

func stop() -> void:
	_running = false

func _process(delta: float) -> void:
	if not _running:
		return

	_time += delta

	while _time >= (_beat_index + 1) * _spb:
		_beat_index += 1
		emit_signal("beat", _beat_index, _beat_index * _spb)
