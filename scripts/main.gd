extends Node2D

@onready var key_listener = $KeyListener
@onready var character = $CombatRoot/Combat/player/TestCharacter/HitboxHurtbox/Character
@onready var music: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var note_spawner: NoteSpawner = $NoteSpawner

@export var falling_key_scene: PackedScene
@export var notes_path: NodePath
@export var spawn_x: float = 1200.0
@export var spawn_y: float = 500.0

@export var texture_a: Texture2D  # ★黄色矢印
@export var texture_s: Texture2D  # ★青矢印

var notes_node: Node

func _ready() -> void:
	notes_node = get_node(notes_path)
	key_listener.rhythm_action.connect(_on_rhythm_action)
	_play_selected_song()
	
	if GameSettings.song_path != "":
		var bytes := FileAccess.get_file_as_bytes(GameSettings.song_path)
		if not bytes.is_empty():
			var mp3 := AudioStreamMP3.new()
			mp3.data = bytes
			music.stream = mp3
			music.play()
		else:
			push_warning("Failed to read: " + GameSettings.song_path)	

func _on_rhythm_action(action: String) -> void:
	character.do_attack(action)

func _on_spawn_timer_timeout() -> void:
	var note := falling_key_scene.instantiate() as FallingKey
	note.global_position = Vector2(spawn_x, spawn_y)
	note.key = &"A"
	note.note_texture = texture_a
	note.sprite_scale = 0.3   # ← ここで小さく
	notes_node.add_child(note)

	
	


func _on_spawn_timer_s_timeout() -> void:
	_spawn_s_note_delayed()

func _spawn_s_note_delayed() -> void:
	await get_tree().create_timer(0.35).timeout

	var note := falling_key_scene.instantiate() as FallingKey
	note.global_position = Vector2(spawn_x, spawn_y)
	note.key = &"S"
	note.note_texture = texture_s
	note.sprite_scale = 0.3   # 同じ or 別の値でもOK
	notes_node.add_child(note)
	
func _play_selected_song() -> void:
	if GameSettings.song_path == "":
		print("No song selected.")
		return

	var bytes := FileAccess.get_file_as_bytes(GameSettings.song_path)
	if bytes.is_empty():
		push_warning("Failed to read: " + GameSettings.song_path)
		return

	var mp3 := AudioStreamMP3.new()
	mp3.data = bytes

	music.stream = mp3
	music.play()
	await get_tree().process_frame
	note_spawner.start_from_song()
