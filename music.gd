extends Node

var music_player := AudioStreamPlayer.new()

func _ready() -> void:
	var track = preload("res://audio/monume.mp3")
	
	music_player.stream = track
	music_player.bus = "Master"
	add_child(music_player)
	
# play onc e track ovear.
	music_player.finished.connect(_on_music_finished)
	music_player.play()

func _on_music_finished() -> void:
	music_player.play()
