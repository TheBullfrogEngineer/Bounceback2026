extends CharacterBody2D


var player
var xp_count = 1
var camera
var speed: float = 1065.0
var can_damage = true
#@onready var sprite = $AnimatedSprite2D
const DEATH_SOUNDS := [
	preload("res://Assets/Audio/SFX/Enemies/sfx_enemy_death_a.wav"),
	preload("res://Assets/Audio/SFX/Enemies/sfx_enemy_death_b.wav"),
]

func _ready() -> void:
	#sprite.play("idle")
	add_to_group("enemy")
	player = get_tree().get_first_node_in_group("player")
	camera = get_tree().get_first_node_in_group("camera")
	
func _physics_process(delta: float) -> void:
	xp_count *= Levelmanager.xp_multiplier
	var overlappers = $Area2D.get_overlapping_bodies()
	for body in overlappers:
		if body.is_in_group("player"):
			if player.dashing or player.exploding:
				die()
			elif player.random(player.chance) and can_damage:
				can_damage = false
				$Timer.start()
				die()
			elif can_damage:
				can_damage = false
				$Timer.start()
				player.take_damage(5)
	var direction = (player.global_position-global_position).normalized()
	velocity = lerp(velocity, direction * speed, 8.5 * delta)
	move_and_slide()
		
func die():
	Sfx.play(DEATH_SOUNDS.pick_random())
	player.xpbar.xp += xp_count
	player.combo += 1
	player.kill_streak.start_combo()
	camera.trigger_shake()
	queue_free()


func _on_timer_timeout() -> void:
	can_damage = true
