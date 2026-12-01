extends Node2D

@onready var cyrax = $AnimatedSprite2D

func _ready() -> void:
	cyrax.play("default")
