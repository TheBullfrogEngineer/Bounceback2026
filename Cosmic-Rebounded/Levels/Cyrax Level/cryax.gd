extends Node2D

@onready var cyrax = $Area2D/AnimatedSprite2D

func _ready() -> void:
	cyrax.play("default")

func _process(delta: float) -> void:
	$Waypoint.visible = Levelmanager.cryax


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name != "Triangle":
		return
	elif Levelmanager.cryax == true:
		get_tree().change_scene_to_file.call_deferred("res://Levels/Cyrax Level/cyrax.tscn")
