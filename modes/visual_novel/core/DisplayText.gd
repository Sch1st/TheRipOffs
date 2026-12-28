class_name VNDisplayText
extends VNDialogue

@export var character: String
@export var text: String
@export var wait_time: float = 0.05

func _init(
	in_character: String,
	in_text: String,
	in_wait_time: float
) -> void:
	character = in_character
	text = in_text
	wait_time = in_wait_time
