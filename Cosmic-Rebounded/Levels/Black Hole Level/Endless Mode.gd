extends Node2D
var elapsed = 0.0
var stage = 0
@onready var stage_number: Label = $"CanvasLayer/Stage Number"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	elapsed += 1 * delta
	stage_number.text = "Stage " + str(stage)
	if elapsed >= 60:
		stage += 1 
		elapsed = -15
	if elapsed <= -10:
		stage_number.visible = true
	else:
		stage_number.visible = false
		
