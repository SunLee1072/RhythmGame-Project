extends Node2D

@onready var key_listener = $KeyListener
@onready var character = $CombatRoot/Combat/player/TestCharacter/HitboxHurtbox/Character
@onready var music: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var note_spawner: NoteSpawner = $NoteSpawner
@onready var result_screen = $ResultScreen

@export var falling_key_scene: PackedScene
@export var notes_path: NodePath
@export var spawn_x: float = 1200.0
@export var spawn_y: float = 500.0

@export var texture_a: Texture2D
@export var texture_s: Texture2D
@export var default_song: AudioStream
@export var default_bpm: float = 120.0

var notes_node: Node

func _ready() -> void:
	notes_node = get_node(notes_path)
	key_listener.rhythm_action.connect(_on_rhythm_action)
	_play_selected_song()

	music.finished.connect(_on_song_finished)
	
func _on_rhythm_action(action: String) -> void:
	_log_hit_time(action)
	character.do_attack(action)

func _on_spawn_timer_timeout() -> void:
	var note := falling_key_scene.instantiate() as FallingKey
	note.global_position = Vector2(spawn_x, spawn_y)
	note.key = &"A"
	note.note_texture = texture_a
	note.sprite_scale = 0.3
	notes_node.add_child(note)

	
	
func _on_song_finished() -> void:
	result_screen.show_results(ScoreManager.score, ScoreManager.max_combo)

func _on_spawn_timer_s_timeout() -> void:
	_spawn_s_note_delayed()

func _spawn_s_note_delayed() -> void:
	await get_tree().create_timer(0.35).timeout

	var note := falling_key_scene.instantiate() as FallingKey
	note.global_position = Vector2(spawn_x, spawn_y)
	note.key = &"S"
	note.note_texture = texture_s
	note.sprite_scale = 0.3
	notes_node.add_child(note)
	
func _play_selected_song() -> void:
	var using_default := (GameSettings.song_path == "")

	if using_default:
		if default_song == null:
			push_warning("default_song is not set.")
			return
		music.stream = default_song
	else:
		var bytes := FileAccess.get_file_as_bytes(GameSettings.song_path)
		if bytes.is_empty():
			push_warning("Failed to read: " + GameSettings.song_path)
			return

		var mp3 := AudioStreamMP3.new()
		mp3.data = bytes
		music.stream = mp3

	music.play()

	note_spawner.set_music_player(music)

	if using_default:
		note_spawner.load_chart(_chart_special())
	else:
		note_spawner.load_chart(_chart_simple(GameSettings.bpm))

func _chart_special() -> Array[Dictionary]:
	return [
		{"t": 1.40, "key": &"A"}, #1
		{"t": 2.45, "key": &"S"}, #2
		{"t": 3.50, "key": &"A"}, #3
		{"t": 4.55, "key": &"A"}, #4
		
		{"t": 5.60, "key": &"S"},
		{"t": 6.65, "key": &"A"},
		{"t": 7.70, "key": &"S"},
		{"t": 8.75, "key": &"A"},
		{"t": 9.80, "key": &"S"},
		{"t": 10.85, "key": &"A"},
		{"t": 11.90, "key": &"S"},
		{"t": 12.95, "key": &"A"},
		{"t": 14.00, "key": &"S"},
		
		{"t": 14.514, "key": &"A"},
{"t": 15.048, "key": &"S"},
{"t": 15.591, "key": &"A"},
{"t": 16.082, "key": &"S"},
{"t": 16.596, "key": &"A"},
{"t": 17.127, "key": &"S"},
{"t": 17.716, "key": &"A"},
{"t": 18.174, "key": &"S"},
{"t": 18.781, "key": &"A"},
{"t": 19.260, "key": &"S"},
{"t": 19.774, "key": &"A"},
{"t": 20.253, "key": &"S"},
{"t": 20.819, "key": &"A"},
{"t": 21.266, "key": &"S"},
{"t": 21.811, "key": &"A"},
{"t": 22.302, "key": &"S"},
{"t": 22.900, "key": &"A"},
{"t": 23.390, "key": &"S"},
{"t": 23.921, "key": &"A"},
{"t": 24.412, "key": &"S"},
{"t": 24.978, "key": &"A"},
{"t": 25.492, "key": &"S"},
{"t": 26.023, "key": &"A"},
{"t": 26.537, "key": &"S"},
{"t": 27.079, "key": &"A"},
{"t": 27.561, "key": &"S"},
{"t": 28.072, "key": &"A"},
{"t": 28.615, "key": &"S"},
{"t": 29.149, "key": &"A"},
{"t": 29.663, "key": &"S"},
{"t": 30.217, "key": &"A"},
{"t": 30.728, "key": &"S"},
{"t": 31.198, "key": &"A"},
{"t": 31.773, "key": &"S"},
{"t": 32.327, "key": &"A"},
{"t": 32.786, "key": &"S"},
{"t": 33.363, "key": &"A"},
{"t": 33.874, "key": &"S"},
{"t": 34.388, "key": &"A"},
{"t": 34.919, "key": &"A"},
{"t": 35.209, "key": &"A"},
{"t": 35.497, "key": &"S"},
{"t": 35.975, "key": &"A"},
{"t": 36.521, "key": &"S"},
{"t": 37.020, "key": &"A"},
{"t": 37.502, "key": &"S"},
{"t": 38.025, "key": &"A"},
{"t": 38.559, "key": &"S"},
{"t": 39.049, "key": &"A"},
{"t": 39.604, "key": &"A"},
{"t": 40.114, "key": &"S"},
{"t": 40.669, "key": &"A"},
{"t": 41.151, "key": &"S"},
{"t": 41.673, "key": &"A"},
{"t": 42.184, "key": &"S"},
{"t": 42.706, "key": &"A"},
{"t": 43.240, "key": &"A"},
{"t": 43.528, "key": &"A"},
{"t": 43.806, "key": &"S"},
{"t": 44.317, "key": &"A"},
{"t": 44.840, "key": &"S"},
{"t": 45.342, "key": &"A"},
{"t": 45.885, "key": &"S"},
{"t": 46.387, "key": &"A"},
{"t": 46.898, "key": &"S"},
{"t": 47.432, "key": &"A"},
{"t": 48.488, "key": &"A"},
{"t": 49.513, "key": &"A"},
{"t": 50.558, "key": &"A"},
{"t": 51.614, "key": &"A"},
{"t": 52.647, "key": &"S"},
{"t": 53.716, "key": &"S"},
{"t": 54.749, "key": &"S"},
{"t": 55.785, "key": &"S"},
{"t": 56.830, "key": &"A"},
{"t": 57.907, "key": &"A"},
{"t": 58.931, "key": &"A"},
{"t": 59.976, "key": &"A"},
{"t": 61.033, "key": &"S"},
{"t": 62.046, "key": &"S"},
{"t": 63.134, "key": &"S"},
{"t": 64.124, "key": &"S"},
{"t": 64.670, "key": &"A"},
{"t": 65.180, "key": &"S"},
{"t": 66.217, "key": &"A"},
{"t": 66.855, "key": &"S"},
{"t": 67.389, "key": &"A"},
{"t": 68.478, "key": &"A"},
{"t": 68.713, "key": &"A"},
{"t": 68.988, "key": &"S"},
{"t": 69.470, "key": &"A"},
{"t": 70.579, "key": &"A"},
{"t": 71.528, "key": &"A"},
{"t": 72.561, "key": &"A"},
{"t": 73.084, "key": &"A"},
{"t": 73.650, "key": &"S"},
{"t": 74.738, "key": &"A"},
{"t": 75.240, "key": &"S"},
{"t": 75.783, "key": &"A"},
{"t": 76.808, "key": &"A"},
{"t": 77.075, "key": &"S"},
{"t": 77.330, "key": &"A"},
{"t": 77.844, "key": &"A"},
{"t": 78.898, "key": &"A"},
{"t": 79.847, "key": &"S"},
{"t": 80.903, "key": &"S"},
{"t": 81.971, "key": &"A"},
{"t": 82.526, "key": &"S"},
{"t": 83.048, "key": &"A"},
{"t": 83.582, "key": &"S"},
{"t": 84.073, "key": &"A"},
{"t": 84.604, "key": &"S"},
{"t": 85.094, "key": &"A"},
{"t": 86.609, "key": &"S"},
{"t": 87.164, "key": &"A"},
{"t": 87.666, "key": &"S"},
{"t": 88.180, "key": &"A"},
{"t": 88.711, "key": &"S"},
{"t": 89.233, "key": &"A"},
{"t": 89.788, "key": &"S"},
{"t": 90.313, "key": &"A"},
{"t": 90.836, "key": &"S"},
{"t": 91.346, "key": &"A"},
{"t": 91.869, "key": &"S"},
{"t": 92.383, "key": &"A"},
{"t": 92.873, "key": &"S"},
{"t": 93.384, "key": &"A"},
{"t": 93.895, "key": &"S"},
{"t": 94.461, "key": &"A"},
{"t": 94.963, "key": &"S"},
{"t": 95.529, "key": &"A"},
{"t": 96.051, "key": &"S"},
{"t": 96.562, "key": &"A"},
{"t": 97.096, "key": &"S"},
{"t": 97.598, "key": &"A"},
{"t": 98.129, "key": &"S"},
{"t": 98.611, "key": &"A"},
{"t": 99.122, "key": &"S"},
{"t": 99.668, "key": &"A"},
{"t": 100.211, "key": &"S"},
{"t": 100.713, "key": &"A"},
{"t": 101.255, "key": &"S"},
{"t": 101.778, "key": &"A"},
{"t": 102.312, "key": &"S"},
{"t": 102.834, "key": &"A"},
{"t": 103.400, "key": &"S"},
{"t": 104.039, "key": &"A"},
{"t": 104.457, "key": &"S"},
{"t": 104.916, "key": &"A"},
{"t": 105.438, "key": &"S"},
{"t": 105.960, "key": &"A"},
{"t": 106.451, "key": &"S"},
{"t": 106.930, "key": &"A"},
{"t": 107.516, "key": &"S"},
{"t": 108.018, "key": &"A"},
{"t": 108.561, "key": &"S"},
{"t": 109.107, "key": &"A"},
{"t": 109.641, "key": &"S"},
{"t": 110.131, "key": &"A"},
{"t": 110.662, "key": &"S"},
{"t": 111.197, "key": &"A"},
{"t": 111.710, "key": &"S"},
{"t": 112.253, "key": &"S"},
{"t": 112.564, "key": &"S"},
{"t": 112.851, "key": &"A"},
{"t": 113.321, "key": &"S"},
{"t": 113.852, "key": &"A"},
{"t": 114.354, "key": &"S"},
{"t": 114.865, "key": &"A"},
{"t": 115.356, "key": &"S"},
{"t": 115.870, "key": &"A"},
{"t": 116.412, "key": &"S"},
{"t": 117.437, "key": &"A"},
{"t": 118.473, "key": &"A"},
{"t": 119.538, "key": &"A"},
{"t": 120.563, "key": &"A"},
{"t": 121.587, "key": &"S"},
{"t": 122.600, "key": &"S"},
{"t": 123.593, "key": &"S"},
{"t": 124.626, "key": &"S"},
{"t": 125.715, "key": &"A"},
{"t": 126.728, "key": &"S"},
{"t": 127.828, "key": &"A"},
{"t": 128.905, "key": &"A"},
{"t": 129.204, "key": &"A"},
{"t": 129.479, "key": &"S"},
{"t": 129.970, "key": &"A"},
{"t": 130.556, "key": &"S"},
{"t": 131.026, "key": &"A"},
{"t": 131.549, "key": &"S"},
{"t": 132.028, "key": &"A"},
{"t": 132.562, "key": &"S"},
{"t": 133.064, "key": &"A"},
		
		
		
	]
	
func _chart_simple(bpm: float) -> Array[Dictionary]:
	var chart: Array[Dictionary] = []
	var spb := 60.0 / bpm   # seconds per beat
	var start_t := 1.0      # 最初のノーツが着地する時刻

	for n in range(16):
		var key := (&"A" if n % 2 == 0 else &"S")
		chart.append({
			"t": start_t + n * spb,
			"key": key
		})

	return chart
	
	
func _log_hit_time(action: String) -> void:
	if music == null:
		return

	var t := music.get_playback_position()
	print("HIT ", action, " at ", "%.3f" % t)
