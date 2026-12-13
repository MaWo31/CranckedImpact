extends HSlider



func _on_value_changed(value: float) -> void:
	Music.volume_db = linear_to_db(value / 100.0)
