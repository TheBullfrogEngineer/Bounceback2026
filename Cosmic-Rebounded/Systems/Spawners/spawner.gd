extends Node2D
@export var enemy_scenes: Array[PackedScene] = []
@export var enemy_spawn_count: int = 10
@export var enemy_spawn_radius: float = 1000.0
@export var max_enemies_on_screen: int = 100
@onready var timer: Timer = $Timer


func _on_timer_timeout() -> void:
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
			global_position
			+ Vector2.from_angle(angle) * enemy_spawn_radius
		)
