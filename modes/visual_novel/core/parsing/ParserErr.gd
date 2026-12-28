class_name ParserErr
extends ParserResult

var position: int
var found: String
var expected: String

func _init(
	p_position: int,
	p_found: String,
	p_expected: String
	) -> void:
	position = p_position
	found = p_found
	expected = p_expected

