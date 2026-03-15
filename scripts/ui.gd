extends CanvasLayer

@onready var meter: TextureProgressBar = $DanceMeter
@onready var judge_text: Label = $JudgeText

var score: int = 0
var judge_tween: Tween = null

var fever_rainbow: bool = false
var rainbow_hue: float = 0.0

func _ready():
	ScoreManager.meter_changed.connect(_on_meter_changed)
	ScoreManager.fever_started.connect(_on_fever_start)
	ScoreManager.fever_ended.connect(_on_fever_end)

func _process(delta: float) -> void:
	if fever_rainbow:
		rainbow_hue += delta * 0.8
		if rainbow_hue > 1.0:
			rainbow_hue -= 1.0

		var pulse := 0.85 + 0.15 * sin(Time.get_ticks_msec() / 80.0)
		meter.tint_progress = Color.from_hsv(rainbow_hue, 1.0, pulse)

func add_judgement(result: StringName, amount: float) -> void:
	_show_judge_text(result)
	meter.value = clamp(meter.value + amount, meter.min_value, meter.max_value)
	score += int(amount * 10)

func _show_judge_text(result: StringName) -> void:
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

func _on_meter_changed(v: float) -> void:
	meter.value = v

func _on_fever_start() -> void:
	fever_rainbow = true
	rainbow_hue = 0.0

func _on_fever_end() -> void:
	fever_rainbow = false
	meter.tint_progress = Color(0, 0.9, 1.0)
