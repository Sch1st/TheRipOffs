extends Control

var button_list: Array[Button]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		if child is TextureRect:
			button_list.append(child.get_child(0))
	print(button_list)
