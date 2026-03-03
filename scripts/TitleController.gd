extends Control

@export var main_menu_scene: PackedScene
@export var default_bpm: int = 120

@onready var start_button: Button = $Center/StartButton
@onready var bpm_button: Button = $Center/BPMButton
@onready var song_button: Button = $Center/SongButton
@onready var settings_button: Button = $BottomRight/SettingsButton
@onready var exit_button: Button = $BottomRight/ExitButton

@onready var bpm_dialog: AcceptDialog = $PopupLayer/BPMDialog
@onready var bpm_input: LineEdit = $PopupLayer/BPMDialog/BPMInput

@onready var song_file_dialog: FileDialog = $PopupLayer/SongFileDialog
@onready var audio_player: AudioStreamPlayer = $AudioStreamPlayer

var allow_start_input := true
var bpm: float = 120

var selected_song_path: String = ""
var selected_song_stream: AudioStreamMP3 = null

const MIN_BPM := 0
const MAX_BPM := 1000

func _ready() -> void:
	bpm = default_bpm
	_update_bpm_text()
	_update_song_text()

	# Button signals
	start_button.pressed.connect(_on_start_pressed)
	bpm_button.pressed.connect(_open_bpm_dialog)
	song_button.pressed.connect(_open_song_file_dialog)
	settings_button.pressed.connect(_on_settings_pressed)
	exit_button.pressed.connect(_on_exit_pressed)

	# Dialog signals
	bpm_dialog.confirmed.connect(_apply_bpm_from_input)
	song_file_dialog.file_selected.connect(_on_song_file_selected)
	song_file_dialog.canceled.connect(_on_song_dialog_closed)

func _unhandled_input(event: InputEvent) -> void:
	return

func _on_start_pressed() -> void:
	_go_to_main_menu()

func _open_bpm_dialog() -> void:
	allow_start_input = false
	bpm_dialog.title = "Set BPM"
	bpm_dialog.dialog_text = ""
	bpm_input.text = str(bpm)
	bpm_input.select_all()
	bpm_dialog.popup_centered()
	bpm_input.grab_focus()

func _apply_bpm_from_input() -> void:
	var text := bpm_input.text.strip_edges()
	
	if not text.is_valid_float():
		_show_bpm_error("Please enter a number.")
		return

	var value := float(text)


	if value < MIN_BPM or value > MAX_BPM:
		_show_bpm_error("BPM must be between %d and %d." % [MIN_BPM, MAX_BPM])
		return

	bpm = value
	_update_bpm_text()
	allow_start_input = true

func _show_bpm_error(msg: String) -> void:
	bpm_dialog.title = "Set BPM (Invalid)"
	bpm_dialog.dialog_text = msg

# =========================
# Song picking / loading
# =========================
func _open_song_file_dialog() -> void:
	allow_start_input = false

	# Reset title each time
	song_file_dialog.title = "Select an MP3 file"
	song_file_dialog.popup_centered_ratio(0.8)

func _on_song_dialog_closed() -> void:
	allow_start_input = true

func _on_song_file_selected(path: String) -> void:
	allow_start_input = true
	selected_song_path = path

	var bytes: PackedByteArray = FileAccess.get_file_as_bytes(path)
	if bytes.is_empty():
		_update_song_text("Song: (failed to read file)")
		return

	# Create MP3 stream from raw bytes
	var mp3 := AudioStreamMP3.new()
	mp3.data = bytes
	selected_song_stream = mp3

	# Assign to player (do not auto-play unless you want)
	audio_player.stream = selected_song_stream
	audio_player.stop()

	_update_song_text("Song: %s" % _basename(path))

func _basename(path: String) -> String:
	# Returns file name only
	return path.get_file()

func _update_song_text(forced_text: String = "") -> void:
	if forced_text != "":
		song_button.text = forced_text
		return

	if selected_song_path == "":
		song_button.text = "Pick Song (mp3)"
	else:
		song_button.text = "Song: %s" % _basename(selected_song_path)

# =========================
# Navigation / misc
# =========================
func _go_to_main_menu() -> void:
	if main_menu_scene == null:
		print("Main menu scene not set.")
		return

	# ★タイトルで決めた設定を保存
	GameSettings.bpm = bpm
	GameSettings.song_path = selected_song_path

	get_tree().change_scene_to_packed(main_menu_scene)

func _update_bpm_text() -> void:
	bpm_button.text = "BPM Setting: %.1f" % bpm

func _on_settings_pressed() -> void:
	print("Settings (TODO)")

func _on_exit_pressed() -> void:
	get_tree().quit()
