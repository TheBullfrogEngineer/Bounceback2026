extends Node2D

@onready var cyrax = $Area2D/AnimatedSprite2D

func _ready() -> void:
	cyrax.play("default")
