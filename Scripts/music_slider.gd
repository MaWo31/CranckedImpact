extends HSlider

@onready var sprite_2d: Sprite2D = $"../Button2/Sprite2D"
func _on_value_changed(value: float) -> void:
	Music.volume_db = linear_to_db(value / 100.0)
	Music.muted = false
	sprite_2d.texture = preload("res://Assets/music_icon.png")
