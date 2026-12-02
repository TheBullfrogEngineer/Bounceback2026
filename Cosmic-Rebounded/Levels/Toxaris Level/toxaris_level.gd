extends Node2D

@onready var toxaris = $AnimatedSprite2D

func _ready() -> void:
	toxaris.play("default")
