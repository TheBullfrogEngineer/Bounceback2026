extends Node2D

var pyrax = true
var cryax = true
var toxaris = true

## Mobility Upgrades
# Thrust Upgrades
var Bounce = false
var SpeedI = false
var SpeedII = false
var SpeedIII = false
# Bounce Upgrades
var RetentionI = false
var RetentionII = false
var RetentionIII = false
## Offensive Upgrades
var Dash = false
# Dash Speed Upgrades
var BulletI = false
var BulletII = false
var BulletIII = false
# Dash Duration Upgrades
var EnduranceI = false
var EnduranceII = false
var EnduranceIII = false
# Thorns Upgrades
var BacklashI = false
var BacklashII = false
var BacklashIII = false
# Dash Cooldown Upgrades
var ReboundI = false
var ReboundII = false
var ReboundIII = false
## Defensive Upgrades
# HP Upgrades
var LongevityI = false
var LongevityII = false
var LongevityIII = false
var Juggernaut = false
#  Invincibility Window Upgrades
var IndominabilityI = false
var IndominabilityII = false
var IndominabilityIII = false
# Return From Death Upgrades
var BounceBackI = false
var BounceBackII = false
var BounceBackIII = false
## Scholar Upgrades
# Skill Point per Level Upgrades
var AquisitionI = false
var AquisitionII = false
var AquisitionIII = false
# Exp per Kill Upgrades
var ReaperI = false
var ReaperII = false
var ReaperIII = false
#Exp per Combo
var SuccessionI = false
var SuccessionII = false
var SuccessionIII = false
## Arsonist Upgrades
# Explosive Upgrades
var ExplosivityI = false
var ExplosivityII = false
var ExplosivityIII = false
# Laser Toggle
var DisciplinedRage = false
# Laser Spread Upgrades
var DomainI = false
var DomainII = false
var DomainIII = false
# Laser Cooldown Upgrades
var OverhaulI = false
var OverhaulII = false
var OverhaulIII = false
# Laser Duration Upgrades
var PermanenceI = false
var PermanenceII = false
var PermanenceIII = false
## Apothecary Upgrades
# Lifesteal Upgrades
var LeechI = false
var LeechII = false
var LeechIII = false
var Quenched = false
# Dash Spread Upgrades
var ScythingI = false
var ScythingII = false
var ScythingIII = false
var Harvest = false
# Ghost Form Upgrade
var SpectralI = false
var SpectralII = false
var SpectralIII = false
var Wraith = false

## Skill Tree Avaiable Toggles
#var Apprentice = false
#var Apothecary = false
#var Arsonist = false
var Apprentice = true
var Apothecary = true
var Arsonist = true


func toggle_pyrax():
	pyrax = false
	Arsonist = true
	
	
func toggle_cryax():
	cryax = false
	Apprentice = true
	
func toggle_toxaris():
	toxaris = false
	Apothecary = true
	
var max = 100.0
var level = 0
var value = 0.0
var skillpoints = 1000
var aquisition_count = 1
var xp_multiplier = 1
var multiplier = xp_multiplier

var can_aquisitionI = true
var can_aquisitionII = true
var can_aquisitionIII = true
var can_reaperI = true
var can_reaperII = true
var can_reaperIII = true

func init_xp():
	return value

func init_levels():
	return level

func _process(delta: float) -> void:
	if AquisitionI and can_aquisitionI:
		aquisition_count += 1
		can_aquisitionI = false
	if AquisitionII and can_aquisitionII:
		aquisition_count += 1
		can_aquisitionII = false
	if AquisitionIII and can_aquisitionIII:
		aquisition_count += 1
		can_aquisitionIII = false
	if ReaperI and can_reaperI:
		can_reaperI = false
		xp_multiplier = 1.5
		multiplier = xp_multiplier
	if ReaperII and can_reaperII:
		can_reaperII = false
		xp_multiplier = 2.0
		multiplier = xp_multiplier
	if ReaperIII and can_reaperIII:
		can_reaperIII = false
		xp_multiplier = 3.0
		multiplier = xp_multiplier
	
func add_xp(amount):
	value += amount
	if value >= 100.0:
		value = (value - 100)
		level += 1
		skillpoints += aquisition_count
	return [level, value]
	
func reset_xp():
	value = 0.0
	level = 0
