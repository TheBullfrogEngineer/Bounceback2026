extends Node2D
var elapsed = 0.0
var stage = 0
var stage_time = 63
var can_increase_enemies
@export var player: CharacterBody2D
@onready var stage_number: Label = $"CanvasLayer/Stage Number"
@onready var wave_end: Label = $"CanvasLayer/Wave End"
@export var enemy_scenes: Array[PackedScene] = []
@export var enemy_spawn_count: int = 10
@export var enemy_spawn_radius: float = 1000.0
@export var max_enemies_on_screen: int = 10
@onready var repeating_base_enemies: Timer = $"Spawn Timers/Repeating Base Enemies"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Levelmanager.stage = stage
	repeating_base_enemies.wait_time = 1
	elapsed += 1 * delta
	stage_number.text = "Stage " + str(stage)
	wave_end.visible = true
	# Stage Start
	if elapsed >= 0 and elapsed <= stage_time:
		if int(stage_time -elapsed) < 60:
			wave_end.text = "Stage Duration: 00:" + str(int(stage_time - elapsed))
	# After Wave Stage Message
	if elapsed >= 2 and elapsed <= stage_time - 1:
		repeating_base_enemies.wait_time = 1.0
	elif elapsed >= stage_time - 1 and elapsed <= stage_time:
		get_tree().call_group("enemy", "die")
		get_tree().call_group("projectile", "die")
		repeating_base_enemies.wait_time = 7
	# End Stage
	if elapsed >= stage_time:
		get_tree().call_group("enemy", "die")
		get_tree().call_group("projectile", "die")
		stage += 1 
		elapsed = -5
	# Begin Intermission Time
	if elapsed <= 0 and elapsed >= -5:
		
		wave_end.text = "Intermission: 00:" + str(int(-elapsed) + 1)
	# Display Wave Message
	if elapsed >= 0 and elapsed <= 2:
		stage_number.visible = true
		wave_end.text = "Stage Duration: 1:00"
	else:
		stage_number.visible = false
		

# Start Repeatedly Spawning
func _on_repeating_base_enemies_timeout() -> void:
	max_enemies_on_screen = 10 + (stage * 2)
	var current_enemy_count: int = get_tree().get_nodes_in_group("enemy").size()
	var available_slots: int = max_enemies_on_screen - current_enemy_count

	if available_slots <= 0:
		return

	var spawn_count: int = min(enemy_spawn_count, available_slots)

	for i in spawn_count:
		var scene: PackedScene = enemy_scenes.pick_random()

		if not scene:
			continue

		var enemy: Node2D = scene.instantiate()
		get_tree().current_scene.add_child(enemy)

		var angle: float = randf() * TAU

		enemy.global_position = (
			player.global_position
			+ Vector2.from_angle(angle) * enemy_spawn_radius
		)
		enemy.speed = 500 + (stage * 75)
		if enemy.has_method("set_missle"):
			enemy.set_missle(min(int(1 + (stage/4)), 15), 3 - (3 * (stage / 10)), max((10 - (2 * stage/2)), 2))
