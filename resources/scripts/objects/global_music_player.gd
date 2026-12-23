extends AudioStreamPlayer

@onready var GlobalMusicAnimationPlayer = $GlobalMusicAnimationPlayer

func changeMusic(audio : AudioStream) -> void:
	if audio != stream:
		stream = audio
		play()

func pauseMusic(pauseMusicBool : bool) -> void:
	stream_paused = pauseMusicBool

func fadeMusic(out : bool) -> void:
	if out == true: 
		GlobalMusicAnimationPlayer.play("FadeMusicOut")
	else:
		GlobalMusicAnimationPlayer.play_backwards("FadeMusicOut")
