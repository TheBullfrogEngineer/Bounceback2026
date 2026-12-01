extends Node2D

@onready var toxaris = $Area2D/AnimatedSprite2D

func _ready() -> void:
	toxaris.play("default")
