extends Node

signal score_changed(score: int)
signal combo_changed(combo: int)
signal meter_changed(value: float)
signal fever_started()
signal fever_ended()

var score: int = 0
var combo: int = 0
var max_combo: int = 0

var meter: float = 0.0
var fever_active: bool = false
var fever_timer: float = 0.0

func reset_run():
	score = 0
	combo = 0
	max_combo = 0
	meter = 0.0
	fever_active = false
	fever_timer = 0.0

	emit_signal("score_changed", score)
	emit_signal("combo_changed", combo)
	emit_signal("meter_changed", meter)

func on_hit(accuracy: StringName):
	combo += 1
	if combo > max_combo:
		max_combo = combo

	emit_signal("combo_changed", combo)

	var base := 0
	var meter_gain := 0.0

	match accuracy:
		&"Perfect":
			base = 120
			meter_gain = 8
		&"Great":
			base = 100
			meter_gain = 5
		&"Good":
			base = 70
			meter_gain = 2
		_:
			base = 50

	var bonus := int(combo * 2)
	var multiplier := 2 if fever_active else 1

	score += (base + bonus) * multiplier
	emit_signal("score_changed", score)

	_add_meter(meter_gain)

func on_miss():
	combo = 0
	emit_signal("combo_changed", combo)
	_add_meter(-15)

func _add_meter(amount: float):
	meter = clamp(meter + amount, 0.0, 100.0)
	emit_signal("meter_changed", meter)

	if meter >= 100 and not fever_active:
		_start_fever()

func _start_fever():
	fever_active = true
	fever_timer = 5.0
	emit_signal("fever_started")

func _process(delta):
	if fever_active:
		fever_timer -= delta
		if fever_timer <= 0:
			_end_fever()

func _end_fever():
	fever_active = false
	meter = 0
	emit_signal("meter_changed", meter)
	emit_signal("fever_ended")
