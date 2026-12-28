extends TextureRect
@onready var panel: Panel = $Panel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_button_pressed() -> void:
	if panel.visible == true:
		panel.visible = false
	else:
		panel.visible = true
