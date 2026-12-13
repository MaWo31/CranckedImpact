extends CanvasLayer

@onready var music_slider: HSlider = $MusicSlider
@onready var button_2: Button = $Button2

func _on_button_pressed() -> void:
	GameMaster.restart_level()

func _ready() -> void:
	music_slider.visible = false

func _on_button_2_pressed() -> void:
	music_slider.visible = !music_slider.visible
