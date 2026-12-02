extends Node2D

@onready var beam: ShapeCast2D = $Beam
@onready var line_2d: Line2D = $Line2D
var casting = false
var can_domainI = true
var can_domainII = true
var can_domainIII = true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("laser")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Levelmanager.DomainI and can_domainI:
		can_domainI = false
		beam.shape.size.y += 100
		line_2d.width += 100
	if Levelmanager.DomainII and can_domainII:
		can_domainII = false
		beam.shape.size.y += 200
		line_2d.width += 200
	if Levelmanager.DomainIII and can_domainIII:
		can_domainIII = false
		beam.shape.size.y += 300
		line_2d.width += 300
	if casting == true:
		beam.enabled = true
		line_2d.visible = true
	if casting == false:
		beam.enabled = false
		line_2d.visible = false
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
