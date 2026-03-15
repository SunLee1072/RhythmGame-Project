extends CanvasLayer

@onready var score_label: Label = $Control/ScoreLabel
@onready var combo_label: Label = $Control/ComboLabel
@onready var root_ui: Control = $Control

var _display_score: int = 0
var _tween_score: Tween
var _tween_pop: Tween
var _tween_flash: Tween
var _tween_combo: Tween

# 너가 원하는 감도는 여기만 조절하면 됨
@export var score_count_time := 0.18
@export var pop_scale := 1.06
@export var pop_in_time := 0.06
@export var pop_out_time := 0.10
@export var flash_time := 0.10

func _ready():
	ScoreManager.score_changed.connect(_on_score_changed)
	ScoreManager.combo_changed.connect(_on_combo_changed)

	_display_score = ScoreManager.score
	_on_score_changed(ScoreManager.score)
	_on_combo_changed(ScoreManager.combo)

func _on_score_changed(s: int) -> void:
	# 1) 점수 카운트업(부드럽게 올라가게)
	if _tween_score and _tween_score.is_valid():
		_tween_score.kill()

	var from := _display_score
	var to := s

	_tween_score = create_tween()
	_tween_score.tween_method(func(v):
		_display_score = int(v)
		score_label.text = "SCORE: %08d" % _display_score
	, from, to, score_count_time).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

	
	_pop_ui()

	
	var delta := to - from
	if delta >= 120:
		_flash_score(Color(1.0, 1.0, 0.6))  # Perfect 느낌(노랑)
	elif delta >= 90:
		_flash_score(Color(0.6, 1.0, 1.0))  # Great(하늘)
	else:
		_flash_score(Color(0.7, 1.0, 0.7))  # Good(연초록)

func _on_combo_changed(c: int) -> void:
	if c <= 1:
		combo_label.text = ""
		return

	combo_label.text = "COMBO x%d" % c
	_pop_combo()

func _pop_ui() -> void:
	if _tween_pop and _tween_pop.is_valid():
		_tween_pop.kill()

	root_ui.scale = Vector2.ONE
	_tween_pop = create_tween()
	_tween_pop.tween_property(root_ui, "scale", Vector2(pop_scale, pop_scale), pop_in_time)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_tween_pop.tween_property(root_ui, "scale", Vector2.ONE, pop_out_time)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _flash_score(c: Color) -> void:
	if _tween_flash and _tween_flash.is_valid():
		_tween_flash.kill()

	# Control/Label은 self_modulate로 다루는 게 안전
	var base: Color = score_label.self_modulate
	score_label.self_modulate = c

	_tween_flash = create_tween()
	_tween_flash.tween_property(score_label, "self_modulate", base, flash_time)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _pop_combo() -> void:
	if _tween_combo and _tween_combo.is_valid():
		_tween_combo.kill()

	combo_label.scale = Vector2.ONE
	_tween_combo = create_tween()
	_tween_combo.tween_property(combo_label, "scale", Vector2(1.22, 1.22), 0.05)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_tween_combo.tween_property(combo_label, "scale", Vector2.ONE, 0.10)\
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
