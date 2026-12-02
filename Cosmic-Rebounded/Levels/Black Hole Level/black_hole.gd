extends Node2D

@onready var blackhole = $Area2D/AnimatedSprite2D

func _ready() -> void:
	blackhole.play("default")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name != "Triangle":
		return
	get_tree().change_scene_to_file.call_deferred("res://Levels/Black Hole Level/BlackHole.tscn")
