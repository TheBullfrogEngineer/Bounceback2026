extends Node2D

var pyrax = true
var cryax = true
var aquarius = true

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
# Explosive Upgrades
var ExplosivityI = false
var ExplosivityII = false
var ExplosivityIII = false



func toggle_pyrax():
	pyrax = false
	
	
func toggle_cryax():
	pass
	
func toggle_aquarius():
	pass
	
var max = 100.0
var level = 0
var value = 0.0

func init_xp():
	return value

func init_levels():
	return level
	
func add_xp(amount):
	value += amount
	if value >= 100.0:
		value = (value - 100)
		level += 1
	return [level, value]
	
func reset_xp():
	value = 0.0
	level = 0
