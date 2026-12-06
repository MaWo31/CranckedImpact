extends Camera2D

var rng = RandomNumberGenerator.new()

@export var shake_fade := 0.0

var shake_strength := 0.0

func apply_shake(strength: float):
	shake_strength = strength
	shake_fade = strength / (strength / 4)

func _process(delta: float) -> void:
	if shake_strength > 0.0:
		shake_strength = lerpf(shake_strength,0,shake_fade * delta)
		if shake_strength < 4.0:
			shake_strength = 0.0
		
		offset = randomOffset()
		print(shake_strength)

func randomOffset() -> Vector2:
	return Vector2(rng.randf_range(-shake_strength,shake_strength),rng.randf_range(-shake_strength,shake_strength))
