extends Node2D

var hp := 20
var damage := 1
var speed := 70.0


func _draw() -> void:
	draw_circle(Vector2.ZERO, 12.0, Color.TOMATO)


func take_damage(amount: int) -> void:
	hp -= amount
