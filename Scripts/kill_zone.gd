class_name KillZone extends Area2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		await body.on_death()
		GameMaster.restart_level()
