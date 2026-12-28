extends Node2D


const Enemy = preload("uid://d1aa65r8ba2gt")
const Player = preload("uid://bd7wio1eivvjr")

const WORLD := Vector2(1600, 1200)
const SURVIVE_TIME := 30.0
const SPAWN_INTERVAL := 1.0
const MAX_ENEMIES := 20

var player: Player
var enemies: Array[Enemy] = []
var time_left := SURVIVE_TIME
var spawn_timer := 0.0
var game_over := false
var label: Label
var previous_scene := "" # Add previous scene here before this part gets called


func _ready() -> void:
	player = Player.new()
	player.position = WORLD / 2
	player.z_index = 1
	add_child(player)

	var camera := Camera2D.new()
	player.add_child(camera)

	var hud := CanvasLayer.new()
	add_child(hud)
	label = Label.new()
	label.position = Vector2(12, 12)
	hud.add_child(label)


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, WORLD), Color(0.245, 0.245, 0.245, 1.0))


func _process(delta: float) -> void:
	if game_over:
		if Input.is_physical_key_pressed(KEY_R):
			get_tree().reload_current_scene()
		if Input.is_physical_key_pressed(KEY_Q):
			get_tree().change_scene_to_file(previous_scene) # Change this part too if going back doesn't work
		return

	time_left -= delta
	move_player(delta)

	spawn_timer -= delta
	if spawn_timer <= 0.0 and enemies.size() < MAX_ENEMIES:
		spawn_enemy()
		spawn_timer = SPAWN_INTERVAL

	player_attack(delta)
	move_enemies(delta)

	label.text = "HP: %d\nSurvive for: %d\n" % [maxi(player.hp, 0), ceili(time_left)]

	if player.hp <= 0:
		end_game("You lost!")
	elif time_left <= 0.0:
		end_game("You unlocked (placeholder) !")


func move_player(delta: float) -> void:
	var direction := Vector2.ZERO
	if Input.is_physical_key_pressed(KEY_W):
		direction.y -= 1
	if Input.is_physical_key_pressed(KEY_S):
		direction.y += 1
	if Input.is_physical_key_pressed(KEY_A):
		direction.x -= 1
	if Input.is_physical_key_pressed(KEY_D):
		direction.x += 1
	player.position += direction.normalized() * player.speed * delta
	player.position = player.position.clamp(Vector2.ZERO, WORLD)


func spawn_enemy() -> void:
	var enemy := Enemy.new()
	var offset := Vector2.from_angle(randf() * TAU) * randf_range(200.0, 350.0)
	enemy.position = player.position + offset
	add_child(enemy)
	enemies.append(enemy)


func player_attack(delta: float) -> void:
	player.attack_timer -= delta
	if player.attack_timer > 0.0:
		return

	var nearest: Enemy = null
	var nearest_dist := player.attack_range
	for enemy in enemies:
		var dist := player.position.distance_to(enemy.position)
		if dist <= nearest_dist:
			nearest = enemy
			nearest_dist = dist

	if nearest == null:
		return

	nearest.take_damage(player.damage)
	player.attack_timer = player.attack_speed
	if nearest.hp <= 0:
		enemies.erase(nearest)
		nearest.queue_free()


func move_enemies(delta: float) -> void:
	player.hurt_timer -= delta
	for enemy in enemies:
		if enemy.position.distance_to(player.position) > 26.0:
			enemy.position = enemy.position.move_toward(player.position, enemy.speed * delta)

		if enemy.position.distance_to(player.position) <= 28.0:
			player.take_damage(enemy.damage)


func end_game(message: String) -> void:
	game_over = true
	label.text = "%s\nPress R to restart\nPress Q to quit" % message
