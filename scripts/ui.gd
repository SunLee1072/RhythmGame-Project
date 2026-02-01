extends CanvasLayer

@onready var meter: TextureProgressBar = $DanceMeter
@onready var judge_text: Label = $JudgeText

var score: int = 0
var judge_tween: Tween = null  # ★追加

func add_judgement(result: StringName, amount: float) -> void:
	_show_judge_text(result)
	meter.value = clamp(meter.value + amount, meter.min_value, meter.max_value)
	score += int(amount * 10)

func _show_judge_text(result: StringName) -> void:
	# ★前のアニメが残ってたら消す
	if judge_tween != null and judge_tween.is_running():
		judge_tween.kill()
		judge_tween = null

	judge_text.text = str(result)
	judge_text.visible = true
	judge_text.modulate.a = 1.0
	judge_text.scale = Vector2(1.0, 1.0)

	judge_tween = create_tween()
	judge_tween.tween_property(judge_text, "scale", Vector2(1.2, 1.2), 0.06)
	judge_tween.tween_property(judge_text, "scale", Vector2(1.0, 1.0), 0.06)
	judge_tween.tween_property(judge_text, "modulate:a", 0.0, 0.25)
	judge_tween.tween_callback(func(): judge_text.visible = false)
