class_name UIDialogue
extends Control

@onready var content: RichTextLabel = %Content
@onready var character_name: RichTextLabel = %Name
@onready var type_timer: Timer = %TypeTimer
@onready var pause_timer: Timer = %PauseTimer
@onready var auto_timer: Timer = %AutoTimer

var normal_wait_time: float = 0.5
var current_wait_time: float  = 0.5

enum DialogueState {
	IDLE,
	TYPING,
	PAUSED,
	FINISHED,
	PARSE_ERROR,
}
var dialogue_state: DialogueState = DialogueState.IDLE

enum ControlState {
	MANUAL,
	FAST_FORWARD,
	AUTO,
}
var control_state: ControlState = ControlState.MANUAL

var dialogue: ParserOk
var instruction_index: int = 0

var text_list: Array[VNDisplayText] = []
var text_index: int = 0

# func _input(event: InputEvent) -> void:
# 	if event is InputEventMouseButton \
# 		and event.button_index == MOUSE_BUTTON_LEFT \
# 		and event.pressed:
# 		if dialogue_state in [DialogueState.TYPING, DialogueState.PAUSED]:
# 			type_timer.stop()
# 			pause_timer.stop()
# 			content.visible_characters = -1
# 			dialogue_state = DialogueState.IDLE if text_index < text_list.size() else DialogueState.FINISHED
# 		else: 
# 			next_text()

func _ready() -> void:
	var sample_input: Array[VNDisplayText] = [
		VNDisplayText.new(
			"Mizuki",
			"Hey Ena, is that student A{s=0.15}...?",
			0.05
		),
		VNDisplayText.new(
			"An",
			"Hey.{p=0.7} It is{p=0.7}, pay no attention to him, it's not worth it.",
			0.05
		),
		VNDisplayText.new(
			"Ena",
			"{s=0.15}Lets make him regret ever being born{s=0.18}:)",
			0.05
		),
	]
	set_text_list(sample_input)
	next_text()

func set_text_list(ts: Array[VNDisplayText]):
	text_list = ts
	text_index = 0

func next_text() -> bool:
	auto_timer.stop()
	if text_index >= text_list.size():
		return false

	var current_text = text_list[text_index]
	var parsed = TextParser.parse_text(current_text.text)
	normal_wait_time = current_text.wait_time
	current_wait_time = normal_wait_time
	_apply_type_speed()
	
	if parsed is ParserErr:
		printerr("%s found: %s at %d" % [parsed.expected, parsed.found, parsed.position])
		dialogue_state = DialogueState.PARSE_ERROR
		return false
	elif parsed is ParserOk:
		character_name.text = current_text.character
		_type_message(parsed)

	text_index += 1
	return true

func _apply_type_speed() -> void:
	type_timer.wait_time = current_wait_time * (
		0.7 if control_state == ControlState.FAST_FORWARD else 1.0	
		)

	if dialogue_state == DialogueState.TYPING:
		type_timer.start()
	
func _type_message(input: ParserOk) -> void:
	instruction_index = 0
	type_timer.stop()
	pause_timer.stop()
	dialogue = input
	content.bbcode_text = dialogue.bbcode_text
	content.visible_characters = 0
	dialogue_state = DialogueState.TYPING
	type_timer.start()

func _on_type_timer_timeout() -> void:
	var curr = content.visible_characters
	var is_instruction_empty = instruction_index >= dialogue.instructions.size()
	var instruction = dialogue.instructions[instruction_index] if !is_instruction_empty else null

	if !is_instruction_empty && curr == instruction.position:
		if instruction.type == "speed" and control_state != ControlState.FAST_FORWARD:
			current_wait_time = instruction.value
			_apply_type_speed()
		elif instruction.type == "pause":
			pause_timer.wait_time = instruction.value
			dialogue_state = DialogueState.PAUSED
			type_timer.stop()
			pause_timer.start()
		instruction_index += 1
	elif curr < content.get_total_character_count():
		content.visible_characters += 1
	else:
		type_timer.stop()
		dialogue_state = DialogueState.IDLE if text_index < text_list.size() else DialogueState.FINISHED
		if control_state == ControlState.AUTO\
		and dialogue_state == DialogueState.IDLE:
			auto_timer.start()	

func _on_pause_timer_timeout() -> void:
	dialogue_state = DialogueState.TYPING
	type_timer.start()


func _on_fast_forward_toggled(toggled_on: bool) -> void:
	if toggled_on:
		control_state = ControlState.FAST_FORWARD
	else:
		control_state = ControlState.MANUAL
	_apply_type_speed()


func _on_auto_toggled(toggled_on: bool) -> void:
	if toggled_on:
		control_state = ControlState.AUTO
	else:
		auto_timer.stop()
		control_state = ControlState.MANUAL
	
	_apply_type_speed()

func _on_auto_timer_timeout() -> void:
	if control_state == ControlState.AUTO\
		and dialogue_state == DialogueState.IDLE:
		next_text()
