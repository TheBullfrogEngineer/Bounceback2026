extends CharacterBody2D

@export var laser: Node2D
@export var explosion : PackedScene
@export var camera: Camera2D
@export var speed: float = 650.0
@export var dash_speed: int = 1050
@export var friction: int = 200
@export var bounce_speed_retention: float = 0.9
@export var max_hp: int = 100
@export var enemy_scene: PackedScene
@onready var spawn_location: PathFollow2D = $Path2D/PathFollow2D
@onready var healthbar = $HUD/Healthbar
@onready var xpbar = $HUD/XpBar
@onready var kill_streak = $HUD/Combo
@export var bounce_lock_duration = 0.2
var bounce_lock = false

@export var vulnerable_knockback_force: float = 1400.0
@export var vulnerable_knockback_lock_duration: float = 0.3
@export var vulnerable_invuln_duration: float = 1.5
var knockback_lock = false

var hp: int = max_hp
var dashing = false
var direction: Vector2 = Vector2.ZERO
var dash_direction: Vector2 = Vector2.RIGHT
var can_move = true
var can_dash = false
var can_dashI = true
var can_bounce = false
var can_speedI = true
var can_speedII = true
var can_speedIII = true
var can_retentionI = true
var can_retentionII = true
var can_retentionIII = true
var can_bulletI = true
var can_enduranceI = true
var can_bulletII = true
var can_enduranceII = true
var can_bulletIII = true
var can_enduranceIII = true
var exploding = false
var dash_cooldown = 3.5
var can_explode = false
var can_backlashI = true
var can_backlashII = true
var can_backlashIII = true
var can_reboundI = true
var can_reboundII = true
var can_reboundIII = true
var chance = 0.0
var can_explosivityI = true
var can_explosivityII = true
var can_bouncebackI = true
var can_bouncebackII = true
var can_bouncebackIII = true
var bouncebacks = 0
var can_longevityI = true
var can_longevityII = true
var can_longevityIII = true
var can_juggernaut = true
var can_indominabilityI = true
var can_indominabilityII = true
var can_indominabilityIII = true
var can_laser = true
var can_cast = false
var can_overhaulI = true
var can_overhaulII = true
var can_overhaulIII = true
var laser_cooldown = 20
var can_permanenceI = true
var can_permanenceII = true
var can_permanenceIII = true
var can_spectralI = true
var can_spectralII = true
var can_spectralIII = true
var burn_amount = 0.0
var kill_count = 0

var quenched_speed = speed + 1000
var quenched_dash_speed = dash_speed + 1000
var quenched_bounce_retention = bounce_speed_retention + 0.2
var temp_speed = speed
var temp_dash_speed = dash_speed
var temp_bounce_retention = bounce_speed_retention
var combo = 0
var invincible = false


@onready var scythe: Node2D = $Scythe

@onready var sprite: AnimatedSprite2D = $Sprite2D
@onready var bounce_sound: AudioStreamPlayer2D = $BounceSound
const STUN_SOUNDS := [
	preload("res://Assets/Audio/SFX/Player/sfx_player_damaged.wav"),
	preload("res://Assets/Audio/SFX/Player/sfx_player_stunned.wav"),
]

func random(percent):
	return randf() < (percent / 100)

func _ready() -> void:
	$"HUD/Dash Indicator".visible = false
	add_to_group("player")
	hp = max_hp
	healthbar.init_health(hp)
	dir = (get_global_mouse_position() - global_position).normalized()
	$"HUD/Explosion Cooldown".visible = false
	$"HUD/Laser Cooldown".visible = false
var dir = Vector2.ZERO
var input = "a"

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:

	if not bounce_lock:
		if dir != Vector2.ZERO:
			rotation = lerp_angle(rotation, dir.angle(), 20 * delta)


@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	if Levelmanager.Quenched and hp == max_hp:
		speed = quenched_speed
		dash_speed = quenched_dash_speed
		bounce_speed_retention = quenched_bounce_retention
	else:
		speed  = temp_speed
		dash_speed = temp_dash_speed
		bounce_speed_retention = temp_bounce_retention
		
	$HUD/Skillpoints.text = "Skillpoints: " + str(Levelmanager.skillpoints)
	$"HUD/Explosion Cooldown/Panel/Cooldown".text = "%.1f" %$"explosion cooldown".time_left
	$"HUD/Laser Cooldown/Panel/Cooldown".text = "%.1f" %$"Laser Cooldown".time_left
	if Levelmanager.Bounce:
		can_bounce = true
	if Levelmanager.Dash and can_dashI:
		$"HUD/Dash Indicator".visible = true
		can_dashI = false
		can_dash = true
		$"HUD/Dash Indicator/Indicator".play("Blinking")
	if Levelmanager.SpeedI and can_speedI:
		can_speedI = false
		speed *= 1.25
		temp_speed = speed
		quenched_speed = speed + 1000
	if Levelmanager.SpeedII and can_speedII:
		can_speedII = false
		speed *= 1.25
		temp_speed = speed
		quenched_speed = speed + 1000
	if Levelmanager.SpeedIII and can_speedIII:
		can_speedIII = false
		speed *= 1.25
		temp_speed = speed
		quenched_speed = speed + 1000
	if Levelmanager.BulletI and can_bulletI: 
		can_bulletI = false
		dash_speed = 1250
		temp_dash_speed = dash_speed
		quenched_dash_speed = dash_speed + 1000
	if Levelmanager.BulletII and can_bulletII: 
		can_bulletII = false
		dash_speed = 1500
		temp_dash_speed = dash_speed
		quenched_dash_speed = dash_speed + 1000
	if Levelmanager.BulletIII and can_bulletIII: 
		can_bulletIII = false
		dash_speed = 2000
		temp_dash_speed = dash_speed
		quenched_dash_speed = dash_speed + 1000
	if Levelmanager.EnduranceI and can_enduranceI:
		can_enduranceI = false
		$dash_timer.wait_time += 1
	if Levelmanager.EnduranceII and can_enduranceII:
		can_enduranceII = false
		$dash_timer.wait_time += 2
	if Levelmanager.EnduranceIII and can_enduranceIII:
		can_enduranceIII = false
		$dash_timer.wait_time += 3
	if Levelmanager.RetentionI and can_retentionI:
		can_retentionI = false
		bounce_speed_retention += 0.2
		temp_bounce_retention = bounce_speed_retention
		quenched_bounce_retention = bounce_speed_retention + 0.2
	if Levelmanager.RetentionII and can_retentionII:
		can_retentionII = false
		bounce_speed_retention += 0.2
		temp_bounce_retention = bounce_speed_retention
		quenched_bounce_retention = bounce_speed_retention + 0.2
	if Levelmanager.RetentionIII and can_retentionIII:
		can_retentionIII = false
		bounce_speed_retention += 0.2
		temp_bounce_retention = bounce_speed_retention
		quenched_bounce_retention = bounce_speed_retention + 0.2
	if Levelmanager.BacklashI and can_backlashI:
		can_backlashI = false
		chance = 15.0
	if Levelmanager.BacklashII and can_backlashII:
		can_backlashII = false
		chance = 30.0
	if Levelmanager.BacklashIII and can_backlashIII:
		can_backlashIII = false
		chance = 50.0
	if Levelmanager.ReboundI and can_reboundI:
		can_reboundI = false
		dash_cooldown -= 1
	if Levelmanager.ReboundII and can_reboundII:
		can_reboundII = false
		dash_cooldown -= 1
	if Levelmanager.ReboundIII and can_reboundIII:
		can_reboundIII = false
		dash_cooldown -= 0.9
	if Levelmanager.ExplosivityI and can_explosivityI:
		can_explosivityI = false
		$"HUD/Explosion Cooldown".visible = true
		can_explode = true
	if Levelmanager.ExplosivityII and can_explosivityII:
		can_explosivityII = false
		$"Explosion Radius".shape.radius = 1500.0
	if Levelmanager.ExplosivityIII:
		$"Explosion Radius".shape.radius = 2000.0
		$"explosion cooldown".wait_time = 2.5
	if Levelmanager.BounceBackI and can_bouncebackI:
		can_bouncebackI = false
		bouncebacks = 1
	if Levelmanager.BounceBackII and can_bouncebackII:
		can_bouncebackII = false
		bouncebacks = 2
	if Levelmanager.BounceBackIII and can_bouncebackIII:
		can_bouncebackIII = false
		bouncebacks = 3
	if Levelmanager.LongevityI and can_longevityI:
		healthbar.init_health(150)
		can_longevityI = false
		max_hp = 150
	if Levelmanager.LongevityII and can_longevityII:
		healthbar.init_health(200)
		can_longevityII = false
	if Levelmanager.LongevityIII and can_longevityIII:
		healthbar.init_health(250)
		can_longevityIII = false
		max_hp = 250
	if Levelmanager.Juggernaut and can_juggernaut:
		healthbar.init_health(350)
		can_juggernaut = false
		max_hp = 350
	if Levelmanager.IndominabilityI and can_indominabilityI:
		$invincibility_timer.wait_time += 0.5
		can_indominabilityI = false
	if Levelmanager.IndominabilityII and can_indominabilityII:
		$invincibility_timer.wait_time += 0.5
		can_indominabilityII = false
	if Levelmanager.IndominabilityIII and can_indominabilityIII:
		$invincibility_timer.wait_time += 0.5
		can_indominabilityIII = false
	if Levelmanager.DisciplinedRage:
		$"HUD/Laser Cooldown".visible = true
	if Levelmanager.OverhaulI and can_overhaulI:
		laser_cooldown -= 5
		can_overhaulI = false
	if Levelmanager.OverhaulII and can_overhaulII:
		laser_cooldown -= 5
		can_overhaulII = false
	if Levelmanager.OverhaulIII and can_overhaulIII:
		laser_cooldown -= 5
		can_overhaulIII = false
	if Levelmanager.PermanenceI and can_permanenceI:
		can_permanenceI = false
		$"Laser Duration".wait_time += 2.5
	if Levelmanager.PermanenceII and can_permanenceII:
		can_permanenceII = false
		$"Laser Duration".wait_time += 5
	if Levelmanager.PermanenceIII and can_permanenceIII:
		can_permanenceIII = false
		$"Laser Duration".wait_time += 5
	var controller_dir := Input.get_vector("left", "right", "up", "down")
	if controller_dir != Vector2.ZERO and (input == "a" or input == "c"):
		dir = controller_dir
	elif input == "a" or input == "m":
		dir = (get_global_mouse_position() - global_position).normalized()
	if Input.is_action_just_pressed("dash") and can_dash and can_move:
		dashing = true
		scythe.casting = true
		$DashSound.play()
		can_dash = false
		$"HUD/Dash Indicator/Indicator".play("Disabled")
		$dash_timer.start()
		$dash_cooldown.wait_time = ($dash_timer.wait_time) + dash_cooldown
		$dash_cooldown.start()
	if Input.is_action_pressed("skill_2"):
		if Levelmanager.SpectralI and can_spectralI:
			burn_amount = 10
			can_spectralI = false
		if Levelmanager.SpectralII and can_spectralII:
			burn_amount = 5
			can_spectralII = false
		if Levelmanager.SpectralIII and can_spectralIII:
			burn_amount = 1
			can_spectralIII = false
		if Levelmanager.Wraith:
			burn_amount = 0.5
		take_damage(burn_amount)
		$Harvest.disabled = true
		$Hitbox.disabled = true
		$CollisionShape2D.disabled = true
	elif Input.is_action_just_released("skill_2"):
		$Harvest.disabled = false
		$Hitbox.disabled = false
		$CollisionShape2D.disabled = false
		if Levelmanager.Wraith and can_explode:
			explode()
	if Input.is_action_just_pressed("skill_3") and can_explode:
		explode()
	if Input.is_action_just_pressed("skill_1") and Levelmanager.DisciplinedRage and can_laser:
		$"HUD/Laser Cooldown/Panel".visible = true
		can_laser = false
		laser.casting = true
		can_cast = true
		$"Laser Duration".start()
		$"Laser Cooldown".wait_time = $"Laser Duration".wait_time + laser_cooldown
		$"Laser Cooldown".start()
	if can_move:
		if Input.is_action_pressed("propel"):
			velocity = speed * dir
			if $"Laser Duration".time_left > 0 and can_cast:
				laser.casting = true
			else:
				laser.casting = false
		else:
			velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
			laser.casting = false
		if dashing:
			velocity = dash_speed * dir
			$Sprite2D.animation = "Dashing"
		elif knockback_lock:
			velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
		elif bounce_lock:
			velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
		
	var collision := move_and_collide(velocity * delta)
	if collision and can_bounce == true:
		velocity = velocity.bounce(collision.get_normal()) * bounce_speed_retention
		dash_direction = velocity.normalized()
		rotation = dash_direction.angle()
		$%Effects.play("Bounce")
		_play_bounce()
	@warning_ignore("unused_variable")
	var impact_velocity := velocity
	move_and_slide()
	_handle_wall_collisions()
	#Check this for slide bounce

func explode():
	can_explode = false
	exploding = true
	$"Explosion Radius".disabled = false
	$"explosion timer".start()
	$"explosion cooldown".start()
	$"HUD/Explosion Cooldown/Panel".visible = true
	var _particle = explosion.instantiate()
	_particle.position = global_position
	_particle.rotation = global_rotation
	_particle.emitting = true
	get_tree().current_scene.add_child(_particle)

func _handle_wall_collisions() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		var normal := collision.get_normal()
		
		if collider and collider.is_in_group("enemy"):
			if can_bounce:
				velocity = velocity.bounce(normal) * bounce_speed_retention
				dash_direction = velocity.normalized()
				rotation = dash_direction.angle()
				_play_bounce()
			if dashing or exploding:
				_kill_enemy(collider)
			elif random(chance):
				_kill_enemy(collider)
			else:
				take_damage(15)
		break

func _play_bounce() -> void:
	if bounce_sound.stream:
		camera.trigger_shake()
		bounce_sound.play()

func _kill_enemy(enemy: Node) -> void:
	%Effects.play("Kill")
	@warning_ignore("unused_variable")
	var origin: Vector2 = enemy.global_position
	if enemy.has_method("die"):
		combo += 1
		kill_count += 1
		kill_streak.start_combo()
		if Levelmanager.SuccessionI:
			if combo >= 100:
				xpbar.xp += 50
		if Levelmanager.SuccessionII:
			if combo >= 50:
				xpbar.xp += 50
		if Levelmanager.SuccessionIII:
			if combo >= 25:
				xpbar.xp += 50
		xpbar.xp += (10 * Levelmanager.xp_multiplier)
		if Levelmanager.LeechI:
			hp = min(hp + 10, max_hp)
		if Levelmanager.LeechII:
			hp = min(hp + 15, max_hp)
		if Levelmanager.LeechIII:
			hp  = min(hp + 25, max_hp)
		healthbar.health = hp
		enemy.die()
	else:
		enemy.queue_free()

func take_damage(amount) -> void:
	if invincible == false:
		invincible = true
		$invincibility_timer.start()
		camera.trigger_shake()
		Sfx.play(STUN_SOUNDS.pick_random())
		hp -= amount
		if hp <= -1:
			byebye()
		if hp == 0:
			hp = 1
		healthbar.health = hp
	if invincible == true:
		pass

func byebye():
	if bouncebacks == 1:
		hp = max_hp
		bouncebacks -= 1
	elif bouncebacks == 2:
		hp = max_hp
		bouncebacks -= 1
	elif bouncebacks == 3:
		hp =  max_hp
		bouncebacks -= 1
	else:
		get_tree().paused = true
		Levelmanager.reset_xp()	

func apply_vulnerable_knockback(away_direction: Vector2) -> void:

	dashing = false
	knockback_lock = true
	velocity = away_direction.normalized() * vulnerable_knockback_force
	rotation = away_direction.angle()
	camera.trigger_shake()
	Sfx.play(STUN_SOUNDS.pick_random())

	sprite.modulate.a = 0.5

	get_tree().create_timer(vulnerable_knockback_lock_duration).timeout.connect(func(): knockback_lock = false)

	await get_tree().create_timer(vulnerable_invuln_duration).timeout
	sprite.modulate.a = 1.0

func _on_dash_timer_timeout() -> void:
	dashing = false
	$Sprite2D.animation = "Idle"
	scythe.casting = false

func _on_dash_cooldown_timeout() -> void:
	can_dash = true
	$"HUD/Dash Indicator/Indicator".play("Blinking")
	
	#
	#
	#
	#
	# Add yo-yo feature (Upgrade)
	#
	#
	#
	#


func _on_enemy_spawn_timer_timeout() -> void:
	if !Levelmanager.Wraith:
		if enemy_scene == null:
			return
		spawn_location.progress_ratio = randf()
		var enemy = enemy_scene.instantiate()
		enemy.global_position = spawn_location.global_position
		get_tree().current_scene.add_child(enemy)
	else:
		pass

func _on_invincibility_timer_timeout() -> void:
	invincible = false


func _on_explosion_timer_timeout() -> void:
	$"Explosion Radius".disabled = true
	exploding = false


func _on_explosion_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		_kill_enemy(body)


func _on_explosion_cooldown_timeout() -> void:
	can_explode = true
	$"HUD/Explosion Cooldown/Panel".visible = false


func _on_laser_cooldown_timeout() -> void:
	can_laser = true
	$"HUD/Laser Cooldown/Panel".visible = false

func _on_laser_duration_timeout() -> void:
	can_cast = false
