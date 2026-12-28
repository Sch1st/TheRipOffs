class_name TextParser
extends RefCounted

static func validate_tag(regexMatch: RegExMatch) -> bool:
	var value = regexMatch.get_string(2)
	if value.to_float() <= 0:
		return false
	return true

static func parse_text(source: String) -> ParserResult:
	var tag_regex = RegEx.new()
	tag_regex.compile("\\{([ps])=(-?\\d+(?:\\.\\d+)?)\\}")
	var regex = RegEx.new()
	regex.compile("\\{([ps])=([^}]*)\\}")

	var clean: Array[String] = []
	var instructions: Array[ParserInstructionEntry] = []

	var clean_index = 0
	var source_index = 0
	var regexMatch = regex.search(source)
	while regexMatch:
		var i = regexMatch.get_start()
		var error_position = source_index + i

		var numeric_match = tag_regex.search(regexMatch.get_string())
		if not validate_tag(regexMatch) or numeric_match == null:
			return ParserErr.new(error_position, regexMatch.get_string(2), 
				"Expected positive float")


		var text = source.substr(0, i)
		var tag_type = regexMatch.get_string(1)
		var value = regexMatch.get_string(2).to_float()

		clean.append(text)
		clean_index += text.length()
		source_index += regexMatch.get_end()

		var instruction_type = "pause" if tag_type == "p" else "speed"
		instructions.append(
			ParserInstructionEntry.new(
				instruction_type,
				value,
				clean_index
			)
		)

		source = source.substr(regexMatch.get_end())
		regexMatch = regex.search(source)

	clean.append(source)

	return ParserOk.new(
		"".join(clean),
		instructions
		)	
