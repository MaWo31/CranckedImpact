extends CanvasLayer
@onready var button: Button = $Button
@onready var label: Label = $Label

func _ready() -> void:
	label.visible = false

func _on_button_pressed() -> void:
	button.visible = false
	label.visible = true
