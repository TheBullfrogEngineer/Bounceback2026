extends Node2D

@onready var toxaris = $AnimatedSprite2D
@export var player: CharacterBody2D
var can_yellow = true
var can_red = true

func _ready() -> void:
	toxaris.play("default")
	add_to_group("toxaris")

var integrity = 100

func _process(delta: float) -> void:
	if integrity < 70 and can_yellow:
		can_yellow = false
		$"../../CanvasLayer/Label2".add_theme_color_override("font_outline_color", Color.YELLOW)
	if integrity < 30 and can_red:
		can_red = false
		$"../../CanvasLayer/Label2".add_theme_color_override("font_outline_color", Color.RED)
	if integrity <= 0:
			get_tree().change_scene_to_file("res://Levels/Lobby/Lobby.tscn")
	$"../../CanvasLayer/Label2".text = "Integrity: " + str(integrity) + "%"
