extends Node2D

@onready var player: Player = $Player

var colors: Array = ["#FFFFFF", "#FFE0B5", "#FFB8C8", "#EFA5B5", "#FFC49E", "#FFCC80", "#FFE680", "#D5E89B", "#9FE6B5", "#B5DB91", "#91DCE8", "#A5BFFF", "#C5A5F5", "#D5A0E0", "#C8C8C8"]
func _ready() -> void:
	if player:
		player.camera_shook.connect(earthquake)

func earthquake(strength):
	for child in get_children():
		if child is Platform:
			child.shift(strength)

func change_color() -> void:
	var random = randi_range(0,14)
	modulate = Color(colors[random])
