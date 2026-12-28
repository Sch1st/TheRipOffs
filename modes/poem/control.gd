extends Control

@onready var v_box_container: GridContainer = $Panel/MarginContainer/VBoxContainer
var button_list: Array[Button]
@export var poem: PoemWords
@export var character: PoemWords.CHARACTER
@onready var rizz_meter: RizzMeter = $RizzMeter
@onready var label: Label = $Label
@onready var panel_2: Panel = $Panel2
@onready var character_sprite: Characters = $Character

var rizz_value: int = 8
var mistakes: int = 0
var curr_page: int = 1
func _ready() -> void:
	for button: Button in v_box_container.get_children():
		if button is Button:
			button_list.append(button)
	label.text = str(curr_page) + "/5"
	character_sprite.change_sprite(character)
	changeTextOnButtons()

func changeTextOnButtons():
	var new_texts: Array[String] = poem.get_poem_random_words(poem.get_character_words(character)).duplicate()
	print(new_texts.size())
	new_texts.shuffle()
	for button in button_list:
		button.text = new_texts.pop_back()

func _on_button_pressed(button: Button) -> void:
	if poem.check_if_fluff_word(button.text):
		print("WRONGGGGG")
		mistakes += 1
		rizz_value -= mistakes*2
		button.disabled = true
		button.self_modulate = Color(0, 0, 0, 0)
		if mistakes == 3:
			nextPoemWordSet()
	else:
		character_sprite.animation_player.play("happy")
		print("RIGHT")
		rizz_meter.increaseRizzMeter(rizz_value)
		nextPoemWordSet()
	
func nextPoemWordSet():
	mistakes = 0
	for button in button_list:
		button.disabled = false
		button.self_modulate = Color(1.0, 1.0, 1.0, 1.0)
	var new_page = curr_page + 1
	curr_page += 1
	label.text = str(new_page) + "/5"
	changeTextOnButtons()
	rizz_value = 15
	
	if curr_page > 5:
		label.text = "9999999999999999999999999999/5"
		panel_2.visible = true
