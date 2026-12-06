class_name StateMachine extends Node

signal shake_camera(shake_strength)

@export var initial_state: State
@onready var player: CharacterBody2D = $".."

var active_state: State

func _ready() -> void:
	active_state = initial_state
	for child_state: State in get_children():
		child_state.switch_state.connect(change_state)
		child_state.cam_shake.connect(camera_shake)

func _process(delta: float) -> void:
	if active_state:
		active_state.update(delta)

func physics_update(delta: float) -> void:
	if active_state:
		active_state.physics_update(delta)

func change_state(new_state: State) -> void:
	if new_state == active_state:
		return
	
	if active_state:
		active_state.exit_state()
	
	active_state = new_state
	
	if active_state:
		active_state.enter_state()

func camera_shake(shake_strength):
	shake_camera.emit(shake_strength)
