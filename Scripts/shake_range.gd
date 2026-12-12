class_name ShakeRange extends Area2D



func _on_body_entered(body: Node2D) -> void:
	if body is Platform:
		body.in_range = true
