extends Node2D

@onready var top: ShapeCast2D = $Top
@onready var bottom: ShapeCast2D = $Bottom

var casting = false
var can_scythingI = true
var can_scythingII = true
var can_scythingIII = true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("scythe")
	top.shape.size.y = 0
	bottom.shape.size.y = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Levelmanager.ScythingI and can_scythingI:
		can_scythingI = false
		top.target_position.y += 250
		bottom.target_position.y -= 250
	if Levelmanager.ScythingII and can_scythingII:
		can_scythingII = false
		top.target_position.y += 250
		bottom.target_position.y -= 250
	if Levelmanager.ScythingIII and can_scythingIII:
		can_scythingIII = false
		top.target_position.y += 500
		bottom.target_position.y -= 500
	if casting == true:
		top.enabled = true
		bottom.enabled = true
	if casting == false:
		top.enabled = false
		bottom.enabled = false
	if top.is_colliding():
		for i in range(top.get_collision_count()):
			var collider = top.get_collider(i)
			if collider == null:
				return
			if !collider.is_in_group("enemy"):
				collider = collider.get_parent()
			if collider and collider.is_in_group("enemy"):
				if collider.has_method("die"):
					collider.die()
			else:
				pass
	if bottom.is_colliding():
		for i in range(bottom.get_collision_count()):
			var collider = bottom.get_collider(i)
			if collider == null:
				return
			if !collider.is_in_group("enemy"):
				collider = collider.get_parent()
			if collider and collider.is_in_group("enemy"):
				if collider.has_method("die"):
					collider.die()
			else:
				pass
