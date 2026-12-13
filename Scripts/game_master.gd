extends Node

var current_level = 0
var level_count = 3
func next_level() -> void:
	current_level += 1
	if current_level > level_count:
		current_level = 0
		to_thanks()
	else:
		restart_level()
	

func restart_level() -> void:
	get_tree().change_scene_to_file("res://Scenes/level" + str(current_level) + ".tscn")

func to_menu() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")

func to_thanks() -> void:
	get_tree().change_scene_to_file("res://Scenes/thanks_for_playing.tscn")
