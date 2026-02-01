extends CanvasLayer

@onready var score_label: Label = $Control/ScoreLabel
@onready var combo_label: Label = $Control/ComboLabel

func _ready():
	ScoreManager.score_changed.connect(_on_score_changed)
	ScoreManager.combo_changed.connect(_on_combo_changed)

	_on_score_changed(ScoreManager.score)
	_on_combo_changed(ScoreManager.combo)

func _on_score_changed(s: int):
	score_label.text = "SCORE: %08d" % s

func _on_combo_changed(c: int):
	if c <= 1:
		combo_label.text = ""
	else:
		combo_label.text = "COMBO x%d" % c
