class_name KillZone extends Area2D



func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		GameMaster.restart_level()
