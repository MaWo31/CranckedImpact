extends State
@export var run_state: State
@export var jump_state: State
@export var fall_state: State
@onready var player: CharacterBody2D = $"../.."
@onready var sprite: AnimatedSprite2D = %AnimatedSprite2D

func enter_state() -> void:
	sprite.animation = "idle"

func physics_update(_delta: float) -> void:
	if player.velocity.y < 0:
		switch_state.emit(jump_state)
	if player.velocity.y > 0:
		switch_state.emit(fall_state)
	if player.is_on_floor() and Input.get_axis("move_left", "move_right"):
		switch_state.emit(run_state)
