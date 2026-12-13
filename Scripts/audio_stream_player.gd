extends AudioStreamPlayer

var volume := 0.0
var muted := false

func _ready() -> void:
	play()

func toggle_mute():
	muted = !muted
	if muted:
		volume = volume_db
		volume_db = -80
	else:
		print("c")
		volume_db = volume
	print(volume_db)
