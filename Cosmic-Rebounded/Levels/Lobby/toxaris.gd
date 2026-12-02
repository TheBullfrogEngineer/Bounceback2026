extends Node2D

@onready var toxaris = $Area2D/AnimatedSprite2D

func _ready() -> void:
	toxaris.play("default")

func _process(delta: float) -> void:
	$Waypoint/WaypointMarker.visible = Levelmanager.toxaris


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name != "Triangle":
		return
	elif Levelmanager.toxaris == true:
		get_tree().change_scene_to_file.call_deferred("res://Levels/Toxaris Level/toxaris.tscn")
