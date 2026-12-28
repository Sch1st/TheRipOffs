class_name ParserOk
extends ParserResult

var bbcode_text: String
var instructions: Array[ParserInstructionEntry]

func _init(
	p_bbcode_text: String,
    p_instructions: Array[ParserInstructionEntry] = []
	) -> void:
	bbcode_text = p_bbcode_text
	instructions.assign(p_instructions)
