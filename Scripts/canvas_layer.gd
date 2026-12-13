extends CanvasLayer

@onready var music_slider: HSlider = $Control/MusicSlider
@onready var button_2: Button = $Button2
@onready var control: Control = $Control
@onready var sprite_2d: Sprite2D = $Control/Button2/Sprite2D

func _on_button_pressed() -> void:
	GameMaster.restart_level()

func _ready() -> void:
	music_slider.visible = false

func _on_button_2_pressed() -> void:
	Music.toggle_mute()
	if Music.muted:
		sprite_2d.texture = preload("res://Assets/music_icon_muted.png")
	else:
		sprite_2d.texture = preload("res://Assets/music_icon.png")

func _process(_delta: float) -> void:
	var mouse_pos = get_viewport().get_mouse_position()
	music_slider.visible = control.get_global_rect().has_point(mouse_pos)
