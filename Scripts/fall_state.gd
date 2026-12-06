extends State
@onready var player: CharacterBody2D = $"../.."
@export var idle_state: State

var shake_strength := 0.0
var delta_fall := 0.0
var player_start_pos := 0.0
func exit_state() -> void:
	delta_fall = abs(player_start_pos - player.global_position.y) / 100
	shake_strength = 500.0 * (1.0 - exp(-0.03 * delta_fall))
	player.cam_shake(shake_strength)
	print(player_start_pos, ", ", player.global_position.y)
	print(delta_fall, ", ", shake_strength)

func enter_state() -> void:
	delta_fall = 0.0
	shake_strength = 0.0
	player_start_pos = player.global_position.y


func physics_update(_delta: float) -> void:
	if player.velocity.y == 0:
		switch_state.emit(idle_state)
