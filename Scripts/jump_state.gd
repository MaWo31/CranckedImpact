extends State

@onready var player: CharacterBody2D = $"../.."
@export var fall_state: State
@export var idle_state: State
func physics_update(_delta: float) -> void:
	if player.velocity.y > 0:
		switch_state.emit(fall_state)
	if player.velocity.y == 0:
		switch_state.emit(idle_state)
