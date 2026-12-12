extends Node

var current_level = 1
var level_count = 3
func next_level() -> void:
	current_level += 1
	if current_level > level_count:
		current_level = 1
	restart_level()
	

func restart_level() -> void:
	get_tree().change_scene_to_file("res://Scenes/level" + str(current_level) + ".tscn")
