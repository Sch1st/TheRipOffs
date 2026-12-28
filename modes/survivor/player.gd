extends Node2D

var hp := 10
var damage := 10
var speed := 180.0
var attack_speed := 0.5
var attack_range := 80.0
var attack_timer := 0.0
var hurt_timer := 0.0


func _draw() -> void:
	draw_arc(Vector2.ZERO, attack_range, 0.0, TAU, 64, Color(1, 1, 1, 0.2), 1.0)
	draw_circle(Vector2.ZERO, 16.0, Color.BEIGE)


func take_damage(amount: int) -> void:
	if hurt_timer > 0.0:
		return
	hp -= amount
	hurt_timer = 1.0
