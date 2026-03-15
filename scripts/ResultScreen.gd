extends CanvasLayer

@onready var panel: Panel = $Control/Panel
@onready var title_label: Label = $Control/Panel/TitleLabel
@onready var final_score_label: Label = $Control/Panel/FinalScoreLabel
@onready var max_combo_label: Label = $Control/Panel/MaxComboLabel
@onready var replay_button: Button = $Control/Panel/ReplayButton
@onready var quit_button: Button = $Control/Panel/QuitButton

func _ready() -> void:
	visible = false
	replay_button.pressed.connect(_on_replay_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func show_results(final_score: int, max_combo: int) -> void:
	final_score_label.text = "FINAL SCORE: %08d" % final_score
	max_combo_label.text = "MAX COMBO: %d" % max_combo
	visible = true
	get_tree().paused = true

func _on_replay_pressed() -> void:
	get_tree().paused = false
	ScoreManager.reset_run()
	get_tree().reload_current_scene()

func _on_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/TitleScreen.tscn")
