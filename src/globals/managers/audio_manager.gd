extends Node2D

@export var sounds : Array[AudioStreamPlayer2D]

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func play(sound : String) -> void:
	match (sound):
		"sound1":
			sounds[0].play()
		_:
			pass

func stop_all_sounds() -> void:
	for sound in sounds:
		sound.stop()
