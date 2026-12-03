extends Node
@onready var label: Label = $"../../Planet/Toxaris/Label3"

var time_left = 0
var expired: bool = false
@export var player: CharacterBody2D

func _ready() -> void:
	add_to_group("time_left")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if expired:
		return
	if time_left >= 100:
		_change_level()
	time_left += delta
	label.text = "Sheild Repairs: " + str(int(time_left)) + "%"

func _change_level() -> void:
	Levelmanager.toggle_toxaris()
	Levelmanager.skillpoints += (5 * Levelmanager.xp_multiplier)
	Levelmanager.level += (5 * Levelmanager.xp_multiplier)
	get_tree().change_scene_to_file("res://Levels/Lobby/Lobby.tscn")
