class_name Player extends CharacterBody2D

signal camera_shook(strength)
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var camera_2d: Camera2D = %Camera2D
@onready var state_machine: StateMachine = $StateMachine
@onready var sprite: AnimatedSprite2D = %AnimatedSprite2D
@onready var sprite_2d: Sprite2D = $Sprite2D
var can_move := true
var speed = 600.0
var max_vertical_speed = 10000
var jump_velocity = -800.0
var gravity = 2000.0
var down_gravity_mult = 8.0

func _ready() -> void:
	state_machine.shake_camera.connect(cam_shake)
	sprite_2d.visible = false
	sprite_2d.flip_v = true

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		if velocity.y >= 0.01:
			velocity.y += gravity * down_gravity_mult * delta
		else:
			velocity.y += gravity * delta
		velocity.y = clamp(velocity.y, -max_vertical_speed, max_vertical_speed)

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var direction := Input.get_axis("move_left", "move_right")
	if can_move:
		if direction:
			velocity.x = direction * speed
		else:
			velocity.x = move_toward(velocity.x, 0, speed)
		if direction == -1:
			sprite.flip_h = true
		elif direction == 1:
			sprite.flip_h = false

	move_and_slide()
	state_machine.physics_update(delta)

func cam_shake(strength):
	if strength > 10:
		get_parent().change_color()
	print(camera_2d)
	camera_2d.apply_shake(strength)
	camera_shook.emit(strength)

func on_death() -> void:
	can_move = false
	sprite.visible = false
	sprite_2d.flip_h = sprite.flip_h
	sprite_2d.visible = true
	velocity.y = jump_velocity * 1.5
	collision_shape_2d.set_deferred("disabled", "not enabled")
	await get_tree().create_timer(1).timeout
