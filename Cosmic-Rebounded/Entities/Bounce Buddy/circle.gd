extends CharacterBody2D

var direction
var speed = 0
var follow_distance = 150

@export var player: CharacterBody2D


func _physics_process(delta: float) -> void:
	if player:
		var path = player.global_position - global_position
		direction = path.normalized()
		if path.length() > follow_distance:
			speed = 200
		else:
			direction = -path.normalized()
			speed = 50
		velocity = direction * speed
		
	move_and_slide()
