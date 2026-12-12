extends State
@onready var player: CharacterBody2D = $"../.."
@export var jump_state: State
@export var fall_state: State
@export var idle_state: State
@onready var sprite: AnimatedSprite2D = %AnimatedSprite2D


func enter_state() -> void:
	sprite.animation = "run"

func physics_update(_delta: float) -> void:
	if !Input.get_axis("move_left", "move_right"):
		switch_state.emit(idle_state)
	elif Input.get_axis("move_left", "move_right") == -1:
		sprite.flip_h = true
	else:
		sprite.flip_h = false
	if player.velocity.y < 0:
		switch_state.emit(jump_state)
	if player.velocity.y > 0:
		switch_state.emit(fall_state)
