extends TextureButton
class_name SkillNode

@export var data: MobilityData

@onready var panel: Panel = $Panel
@onready var label: Label = $MarginContainer/Label
@onready var line_2d: Line2D = $Line2D
@export var description: Label
@export var title: Label

func _ready():
	level = data.start_level
	label.text = str(level) + "/" + str(data.max_level)
	description.text = data.description
	title.text = data.skill
	texture_normal = data.texture
	description.visible = false
	title.visible = false
	if get_parent() is SkillNode:
		line_2d.add_point(global_position + size/2)
		line_2d.add_point(get_parent().global_position + size/2)
	if level == 1:
		panel.size.y -= 40


var level : int = 0:
	set(value):
		level = value
		label.text = str(level) + "/" + str(data.max_level)

func _on_pressed() -> void:
	if Levelmanager.skillpoints >= data.max_level:
		if level <= data.max_level:
			Levelmanager.skillpoints -= 1
		level = min(level+1, data.max_level)
		panel.size.y -= (40/data.max_level)
		panel.position.y += (40/data.max_level)
		line_2d.default_color = Color(0.0, 0.759, 0.226, 1.0)
		if level == data.max_level:
			for skill in get_children():
				if skill is SkillNode:
					skill.disabled = false
			match data.skill:
			# Mobility.
				# Thrust Upgrades.
				"Speed I":
					Levelmanager.SpeedI = true
				"Speed II":
					Levelmanager.SpeedII = true
				"Speed III":
					Levelmanager.SpeedIII = true
				# Bounce Upgrades.
				"Bounce":
					Levelmanager.Bounce = true
				"Retention I":
					Levelmanager.RetentionI = true
				"Retention II":
					Levelmanager.RetentionII = true
				"Retention III":
					Levelmanager.RetentionIII = true
				
			# Offense
				"Dash":
					Levelmanager.Dash = true
				# Dash Speed Upgrades.
				"Bullet I":
					Levelmanager.BulletI = true
				"Bullet II":
					Levelmanager.BulletII = true
				"Bullet III":
					Levelmanager.BulletIII = true
				# Dash Duration Upgrades.
				"Endurance I":
					Levelmanager.EnduranceI = true
				"Endurance II":
					Levelmanager.EnduranceII = true
				"Endurance III":
					Levelmanager.EnduranceIII = true
				# Thorns Upgrades:
				"Backlash I":
					Levelmanager.BacklashI = true
				"Backlash II":
					Levelmanager.BacklashII = true
				"Backlash III":
					Levelmanager.BacklashIII = true
				# Dash Cooldown Upgrades.
				"Rebound I":
					Levelmanager.ReboundI = true
				"Rebound II":
					Levelmanager.ReboundII = true
				"Rebound III":
					Levelmanager.ReboundIII = true
			# Defense
				# HP Upgrades.
				"Longevity I":
					Levelmanager.LongevityI = true
				"Longevity II":
					Levelmanager.LongevityII = true
				"Longevity III":
					Levelmanager.LongevityIII = true
				"Juggernaut":
					Levelmanager.Juggernaut = true
				# Invincibility Upgrades.
				"Indominability I":
					Levelmanager.IndominabilityI = true
				"Indominability II":
					Levelmanager.IndominabilityII = true
				"Indominability III":
					Levelmanager.IndominabilityIII = true
				# Return From Death Upgrades.
				"Bounce Back I":
					Levelmanager.BounceBackI = true
				"Bounce Back II":
					Levelmanager.BounceBackII = true
				"Bounce Back III":
					Levelmanager.BounceBackIII = true
			# Apprentice
				# Skillpoint Upgrades.
				"Aquisition I":
					Levelmanager.AquisitionI = true
				"Aquisition II":
					Levelmanager.AquisitionII = true
				"Aquisition III":
					Levelmanager.AquisitionIII = true
				# More Exp per Kill Upgrades.
				"Reaper I":
					Levelmanager.ReaperI = true
				"Reaper II":
					Levelmanager.ReaperII = true
				"Reaper III":
					Levelmanager.ReaperIII = true
				# Combo XP Multipler Upgrades.
				"Succession I":
					Levelmanager.SuccessionI = true
				"Succession II":
					Levelmanager.SuccessionII = true
				"Succession III":
					Levelmanager.SuccessionIII = true
			# Arsonist
				# Explosive Upgrades.
				"Explosivity I":
					Levelmanager.ExplosivityI = true
				"Explosivity II":
					Levelmanager.ExplosivityII = true
				"Explosivity III":
					Levelmanager.ExplosivityIII = true
				# Laser Upgrades.
				"Disciplined Rage":
					Levelmanager.DisciplinedRage = true
				# Laser Spread Upgrades
				"Domain I":
					Levelmanager.DomainI = true
				"Domain II":
					Levelmanager.DomainII = true
				"Domain III":
					Levelmanager.DomainIII = true
				# Laser Cooldown Upgrades
				"Overhaul I":
					Levelmanager.OverhaulI = true
				"Overhaul II":
					Levelmanager.OverhaulII = true
				"Overhaul III":
					Levelmanager.OverhaulIII = true
				# Laser Duration Upgrades
				"Permanence I":
					Levelmanager.PermanenceI = true
				"Permanence II":
					Levelmanager.PermanenceII = true
				"Permanence III":
					Levelmanager.PermanenceIII = true
			# Apothecary
				# Lifesteal Upgrades.
				"Leech I":
					Levelmanager.LeechI = true
				"Leech II":
					Levelmanager.LeechII = true
				"Leech III":
					Levelmanager.LeechIII = true
				"Quenched":
					Levelmanager.Quenched = true
				# Dash Spread Upgrades.
				"Scything I":
					Levelmanager.ScythingI = true
				"Scything II":
					Levelmanager.ScythingII = true
				"Scything III":
					Levelmanager.ScythingIII = true
				"Harvest":
					Levelmanager.Harvest = true
				# Ghost Form Upgrades
				"Spectral I":
					Levelmanager.SpectralI = true
				"Spectral II":
					Levelmanager.SpectralII = true
				"Spectral III":
					Levelmanager.SpectralIII = true
				"Wraith":
					Levelmanager.Wraith = true

func _on_mouse_entered() -> void:
	description.text = data.description
	title.text = data.skill
	description.visible = true
	title.visible = true


func _on_mouse_exited() -> void:
	description.visible = false
	title.visible = false
