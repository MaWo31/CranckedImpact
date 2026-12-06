class_name Platform extends AnimatableBody2D
@export var width := 1
@export var width_translation := 128
@export var max_shift_distance: float = 0.0
var shifted := 0.0
@onready var sprite: Sprite2D = $SpriteHolder/Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var sprite_holder: Node2D = %SpriteHolder

func _ready() -> void:
	create_platform_sprite()
	collision_shape.shape = collision_shape.shape.duplicate()
	sprite.scale.x = width / 2
	var col_tiles := width * width_translation
	print(col_tiles, " width= ", width)
	collision_shape.shape.size = Vector2(col_tiles, 128)

func shift(strength):
	var desired_shift := max_shift_distance * (1.0 - exp(-0.003 * strength))
	var shift := minf(desired_shift, max_shift_distance - shifted)
	shifted += shift
	position.y += shift
	print(shift)

func create_platform_sprite():
	sprite_holder.remove_child(sprite)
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
			sprite2d.position.x = -128 * (ceil(width/2) - (i))
		else:
			sprite2d.position.x = (-128 * (ceil(width/2) - (i))) + 64
		sprite_holder.add_child(sprite2d)
