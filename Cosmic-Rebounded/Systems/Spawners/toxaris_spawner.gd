extends Node2D
@export var enemy_scene: PackedScene
@onready var timer: Timer = $Timer
@onready var spawn_location: = $Path2D/PathFollow2D
var toxaris

var can_en = true
var can_en2 = true
func _ready() -> void:
	$"Game Time".start()
	toxaris = get_tree().get_first_node_in_group("toxaris")

func _process(delta: float) -> void:
	if $"Game Time".time_left < 45 and can_en:
		can_en = false
		$"More Enemies".start()
	if $"Game Time".time_left < 20 and can_en2:
		can_en2 = false
		$"Even More Enemies".start()

func _on_timer_timeout() -> void:
	if enemy_scene == null:
			return
	spawn_location.progress_ratio = randf()
	var enemy = enemy_scene.instantiate()
	enemy.global_position = spawn_location.global_position
	get_tree().current_scene.add_child(enemy)


func _on_more_enemies_timeout() -> void:
	if enemy_scene == null:
			return
	spawn_location.progress_ratio = randf()
	var enemy = enemy_scene.instantiate()
	enemy.global_position = spawn_location.global_position
	get_tree().current_scene.add_child(enemy)


func _on_even_more_enemies_timeout() -> void:
	if enemy_scene == null:
			return
	spawn_location.progress_ratio = randf()
	var enemy = enemy_scene.instantiate()
	enemy.global_position = spawn_location.global_position
	get_tree().current_scene.add_child(enemy)
