extends Node

signal score_changed(score: int)
signal combo_changed(combo: int)

var score: int = 0
var combo: int = 0

func reset_run():
	score = 0
	combo = 0
	emit_signal("score_changed", score)
	emit_signal("combo_changed", combo)

func on_hit(accuracy: StringName):
	# accuracy: &"Perfect" / &"Great" / &"Good"
	combo += 1
	emit_signal("combo_changed", combo)

	var base := 0
	match accuracy:
		&"Perfect": base = 120
		&"Great":   base = 100
		&"Good":    base = 70
		_:          base = 50

	# 아케이드 느낌: 콤보 보너스
	var bonus := int(combo * 2)
	score += base + bonus
	emit_signal("score_changed", score)

func on_miss():
	combo = 0
	emit_signal("combo_changed", combo)
