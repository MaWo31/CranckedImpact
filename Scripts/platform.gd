class_name Platform extends AnimatableBody2D
@export var width := 1
@export var width_translation := 128
@export var max_shift_distance: float = 0.0
@export var shift_mult: float = 0.0
@export var is_spiked: bool = false
@export var bot_spike: bool = false
var shifted := 0.0
var in_range := false
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var sprite_holder: Node2D = %SpriteHolder

func _ready() -> void:
	create_platform_sprite()
	collision_shape.shape = collision_shape.shape.duplicate()
	var col_tiles := width * width_translation
	print(col_tiles, " width= ", width)
	collision_shape.shape.size = Vector2(col_tiles, 128)
	if is_spiked:
		var killzone = $KillZone
		var kill_col = killzone.get_node("CollisionShape2D")
		print("Kill col: ", kill_col)
		kill_col.shape = collision_shape.shape
		kill_col.shape.size = Vector2(col_tiles -64, 64)
		for i in width:
			var sprite2d := Sprite2D.new()
			sprite2d.texture = preload("res://Assets/spike.png")
			sprite2d.scale = Vector2(0.5,0.5)
			sprite2d.position.y = -32
			if bot_spike:
				sprite2d.flip_v = true
			if width % 2:
				sprite2d.position.x = -128 * ((width/2) - i)
			else:
				sprite2d.position.x = (-128 * ((width/2) - i)) + 64
			killzone.add_child(sprite2d)

func shift(strength):
	if not in_range:
		return
	var desired_shift := max_shift_distance * (1.0 - exp(-0.001 * shift_mult * strength))
	var shifter := minf(desired_shift, max_shift_distance - shifted)
	shifted += shifter
	position.y += shifter
	print(shifter)

func create_platform_sprite():
	for i in width:
		var sprite2d := Sprite2D.new()
		sprite2d.texture = preload("res://Assets/platform.png")
		sprite2d.region_enabled = true
		if(i == 0):
			sprite2d.region_rect = Rect2(0,0,256,256)
		elif i == width - 1:
			sprite2d.region_rect = Rect2(512,0,256,256)
		else:
			sprite2d.region_rect = Rect2(256,0,256,256)
		sprite2d.scale = Vector2(0.5, 0.5)
		if width % 2:
			sprite2d.position.x = -128 * ((width/2) - i)
		else:
			sprite2d.position.x = (-128 * ((width/2) - i)) + 64
		sprite_holder.add_child(sprite2d)
