extends Node2D

@onready var player: Player = $Player


func _ready() -> void:
	if player:
		player.camera_shook.connect(earthquake)

func earthquake(strength):
	for child in get_children():
		if child is Platform:
			child.shift(strength)
