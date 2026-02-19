extends Control

@export var main_menu_scene: PackedScene
@export var default_bpm: int = 120

@onready var bpm_button: Button = $Center/BPMButton
@onready var settings_button: Button = $BottomRight/SettingsButton
@onready var exit_button: Button = $BottomRight/ExitButton

@onready var bpm_dialog: AcceptDialog = $PopupLayer/BPMDialog
@onready var bpm_input: LineEdit = $PopupLayer/BPMDialog/BPMInput

var allow_start_input := true
var bpm := 120

const MIN_BPM := 60
const MAX_BPM := 200

func _ready() -> void:
	bpm = default_bpm
	_update_bpm_text()

	bpm_button.pressed.connect(_open_bpm_dialog)
	settings_button.pressed.connect(_on_settings_pressed)
	exit_button.pressed.connect(_on_exit_pressed)

	bpm_dialog.confirmed.connect(_apply_bpm_from_input)

func _unhandled_input(event: InputEvent) -> void:
	if not allow_start_input:
		return

	if event.is_pressed():
		# 팝업 떠있으면 시작 입력 무시
		if bpm_dialog.visible:
			return

		# 마우스 클릭이 버튼 위면 시작 전환 막기
		if event is InputEventMouseButton:
			if bpm_button.is_hovered() or settings_button.is_hovered() or exit_button.is_hovered():
				return

		_go_to_main_menu()

func _open_bpm_dialog() -> void:
	allow_start_input = false
	bpm_input.text = str(bpm)
	bpm_input.select_all()
	bpm_dialog.popup_centered()
	bpm_input.grab_focus()

func _apply_bpm_from_input() -> void:
	var text := bpm_input.text.strip_edges()
	if not text.is_valid_int():
		_show_bpm_error("Please enter a number.")
		return

	var value := int(text)
	if value < MIN_BPM or value > MAX_BPM:
		_show_bpm_error("BPM must be between %d and %d." % [MIN_BPM, MAX_BPM])
		return

	bpm = value
	_update_bpm_text()
	allow_start_input = true

func _show_bpm_error(msg: String) -> void:
	# 간단 처리: Dialog 타이틀/텍스트로 알려주기
	# (나중에 Label 추가해서 더 예쁘게 만들 수 있음)
	bpm_dialog.title = "Set BPM (Invalid)"
	bpm_dialog.dialog_text = msg

func _go_to_main_menu() -> void:
	if main_menu_scene == null:
		print("Main menu scene not set.")
		return
	get_tree().change_scene_to_packed(main_menu_scene)

func _update_bpm_text() -> void:
	bpm_button.text = "BPM Setting: %d" % bpm

func _on_settings_pressed() -> void:
	print("Settings (TODO)")

func _on_exit_pressed() -> void:
	get_tree().quit()
