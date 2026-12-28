class_name ParserInstructionEntry
extends RefCounted

@export_enum("pause", "speed") var type: String
@export var value: float
@export var position: int

func _init(
	p_type: String,
	p_value: float,
	p_position: int
	) -> void:
	type = p_type
	value = p_value
	position = p_position
