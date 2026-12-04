extends Area2D
const SPEED: float = 2000.0
const TURN_RATE_DEGREES: float = 100.0
const LIFETIME: float = 10
var target: Node2D
var move_direction: Vector2 = Vector2.RIGHT
var life_timer: float = 0.0
var damage = 25
@export var explosion : PackedScene
func _ready() -> void:
	life_timer = LIFETIME
	body_entered.connect(_on_body_entered)
	add_to_group("projectile")
func set_target(new_target: Node2D) -> void:
	target = new_target
	if target:
		move_direction = global_position.direction_to(target.global_position)
		rotation = move_direction.angle()
func repel(source_position: Vector2) -> void:
	target = null
	move_direction = (global_position - source_position).normalized()
	rotation = move_direction.angle()
func _physics_process(delta: float) -> void:
	damage = min(15 + (Levelmanager.stage * 0.25), 250)
	life_timer -= delta
	if life_timer <= 0.0:
		die()
		return
	if target and is_instance_valid(target):
		var desired_direction: Vector2 = global_position.direction_to(target.global_position)
		var angle_diff: float = move_direction.angle_to(desired_direction)
		var max_turn: float = deg_to_rad(TURN_RATE_DEGREES) * delta
		move_direction = move_direction.rotated(clampf(angle_diff, -max_turn, max_turn))
	global_position += move_direction * SPEED * delta
	rotation = move_direction.angle()
func _on_body_entered(body: Node) -> void:
	if body.is_in_group("boss"):
		return
	if body.is_in_group("enemy"):
		return
	if body.has_method("take_damage"):
		body.take_damage(damage)
		die()
	else:
		die()
		
func die():
	var _particle = explosion.instantiate()
	_particle.position = global_position
	_particle.rotation = global_rotation
	_particle.emitting = true
	get_tree().current_scene.add_child(_particle)
	queue_free()
