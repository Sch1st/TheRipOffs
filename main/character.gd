extends Node2D
class_name Characters

const BONIFACIO = preload("uid://bsvr3ydlejycg")
const GABRIELA = preload("uid://xgem2iveo80m")
const LAPU_LAPU = preload("uid://hj1igxu6o3k0")
const MELCHORA = preload("uid://c1l1gpirua7eu")
const RIZAL = preload("uid://mctt5odda03s")
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func change_sprite(character: PoemWords.CHARACTER):
	match character:
		PoemWords.CHARACTER.RIZAL:
			sprite_2d.texture = RIZAL
		PoemWords.CHARACTER.BONIFACIO:
			sprite_2d.texture = BONIFACIO
		PoemWords.CHARACTER.SILANG:
			sprite_2d.texture = GABRIELA
		PoemWords.CHARACTER.MELCHORA:
			sprite_2d.texture = MELCHORA
		PoemWords.CHARACTER.LAPU_LAPU:
			sprite_2d.texture = LAPU_LAPU
