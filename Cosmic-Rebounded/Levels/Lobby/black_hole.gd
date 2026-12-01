extends Node2D

@onready var blackhole = $Area2D/AnimatedSprite2D

func _ready() -> void:
	blackhole.play("default")
