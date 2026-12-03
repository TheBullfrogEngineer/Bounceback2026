extends Node2D

@onready var beam: ShapeCast2D = $Beam
var casting = false
var can_domainI = true
var can_domainII = true
var can_domainIII = true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("laser")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if casting == true:
		beam.enabled = true
	if casting == false:
		beam.enabled = false
	if beam.is_colliding():
		for i in range(beam.get_collision_count()):
			var collider = beam.get_collider(i)
			if collider == null:
				return
			if !collider.is_in_group("enemy"):
				collider = collider.get_parent()
			if collider and collider.is_in_group("enemy"):
				if collider.has_method("die"):
					collider.die()
			else:
				pass
