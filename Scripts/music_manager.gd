
extends Node

var music_player: AudioStreamPlayer


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	music_player = AudioStreamPlayer.new()
	music_player.name = "BackgroundMusic"
	add_child(music_player)
	music_player.stream = load("res://Sound/peaceful_sleepless.mp3")
	music_player.volume_db = -8.0
	music_player.finished.connect(_on_music_finished)

	music_player.play()


func _on_music_finished() -> void:
	music_player.play()


func stop_music() -> void:
	music_player.stop()


func set_volume(volume_db: float) -> void:
	music_player.volume_db = volume_db
