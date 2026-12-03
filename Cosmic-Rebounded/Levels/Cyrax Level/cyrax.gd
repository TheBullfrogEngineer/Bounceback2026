extends Node2D

@onready var counter: Label = $CanvasLayer/Label/Label2
@onready var player: CharacterBody2D = $Triangle

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	counter.text = str(player.kill_count) + " /10,000"
	
	if player.kill_count >= 10000:
		Levelmanager.toggle_cryax()
		Levelmanager.skillpoints += (10 * Levelmanager.xp_multiplier)
		Levelmanager.level += (10 * Levelmanager.xp_multiplier)
		get_tree().change_scene_to_file("res://Levels/Lobby/Lobby.tscn")
