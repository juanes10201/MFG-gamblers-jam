extends CharacterBody2D

@export var BattleSystemNode : Node2D
@export var MaxSpeed : float = 350.0
@export var MaxRunSpeed : float = 500.0
@export var RunAcc : float = 250.0
@export var InitialSpeed : float = 150.0
@export var MoveAcc : float = 200.0
var VelocityMod : float = 0.0
@export var PhysicsEnabled : bool = false

@onready var SwordUseTimer : Timer = $SwordUseTimer
@onready var SwordCooldownTimer : Timer = $SwordCooldownTimer
@onready var SwordArea : Area2D = $SwordArea

@export var BattleSystem : Node2D
@export var AmountDealDamage : int = 20.0

@export var KickedPlayerTime : float = .5
var IsKickedPlayerTime : float = 0.0
@export var KickedPlayerSpeed : float = -800.0

@export var Camera : Camera2D
@export var BulletPattern : Node2D

@export var PlayerCanFight : bool = true

var EndedBattle : bool = false

@export var PlayerSprite : AnimatedSprite2D
@export var ApplyMultValue : bool = false

func _move_physics(delta : float) -> void:
	var h_direction := Input.get_axis("ui_left", "ui_right")
	var v_direction := Input.get_axis("ui_up", "ui_down")
	PlayerSprite.flip_h = h_direction < 0.0
	var _highest_dim_vel : float = max(abs(velocity.x), abs(velocity.y))
	if(SwordAttacking):
		PlayerSprite.offset = Vector2(-3.15, 3.093)
		PlayerSprite.play("attack")
	elif(_highest_dim_vel >= 0.0):
		PlayerSprite.play("run")
		PlayerSprite.offset.x = -7.9 if !PlayerSprite.flip_h else 7.9
		PlayerSprite.speed_scale = _highest_dim_vel/InitialSpeed
	else:
		PlayerSprite.offset.x = 0.0
		PlayerSprite.play("default")
	if(h_direction || v_direction):
		if(Input.is_action_pressed("player_run")):
			VelocityMod = clamp(VelocityMod, InitialSpeed, MaxRunSpeed)
			VelocityMod += delta*RunAcc
		else:
			VelocityMod = clamp(VelocityMod, InitialSpeed, MaxSpeed)
			VelocityMod += delta*MoveAcc
	else:
		VelocityMod = lerpf(VelocityMod, 0.0, 5*delta)
	
	var _dir = Vector2(h_direction, v_direction).normalized()
	velocity = VelocityMod*_dir

var SwordAttacking : bool = false
func _sword_physics(delta : float) -> void:
	if(SwordAttacking && SwordUseTimer.is_stopped()):
		SwordCooldownTimer.start()
		Trail2D.set_gradient(0)
	SwordAttacking = !SwordUseTimer.is_stopped()
	SwordArea.monitoring = SwordAttacking
	SwordArea.visible = SwordAttacking
	if(!PlayerCanFight): return
	if(SwordCooldownTimer.is_stopped() && Input.is_action_pressed("player_attack")):
		SwordUseTimer.start()
		Trail2D.set_gradient(1)
		JuiceStretchLogic.stretch_size(Vector2(2.2, 2.2), Vector2(.85, .85), .2, true, false, Tween.EASE_OUT, Tween.TRANS_QUINT)

@onready var SelectPosition : Vector2 = global_position
@export var DefaultAmountHitPlayer : int = 200.0
@onready var HitPlayerCooldown : Timer = $HitPlayerCooldown

func hitted_player(amount : int = DefaultAmountHitPlayer) -> void:
	if(EndedBattle): return
	if(IsKickedPlayerTime > 0.0 || !HitPlayerCooldown.is_stopped() || BattleSystemNode.CurrentBattleStatus != BattleSystemNode.BattleStatus.FIGHT): return
	
	JuiceStretchLogic.stretch_size(Vector2(1.2, 1.2), Vector2(.85, .85), .3, true, false)
	
	HitPlayerCooldown.start()
	IsKickedPlayerTime = KickedPlayerTime
	GlobalPlayer.CurrentLife -= amount
	if(GlobalPlayer.CurrentLife <= 0):
		GlobalPlayer.CurrentLife = 0
		on_death()
	Camera.Shake(10.0, 10.0)

@export var Trail2D : Node2D
@onready var JuiceStretchLogic : Node2D = $PlayerSprite/JuiceStretchLogic

@onready var LifePlayerTextInitialPos : Vector2 = $LifePlayerText.position

@export var LowLifePlayerCooldown : float = 0.8
@onready var InitialPlayerCooldowm : float = HitPlayerCooldown.wait_time

@export var ForceTrail2D : bool = false

func _physics_process(delta: float) -> void:
	HitPlayerCooldown.wait_time = LowLifePlayerCooldown if GlobalPlayer.CurrentLife <= 40 else InitialPlayerCooldowm
	Trail2D.set_enabled_timed(ForceTrail2D || PhysicsEnabled)
	JuiceStretchLogic._stretch_tick(delta)
	if(!ApplyMultValue || GlobalPlayer.CurrentLife <= 40):
		$LifePlayerText.text = str(GlobalPlayer.CurrentLife)+"/"+str(GlobalPlayer.InitialLife)
	else:
		$LifePlayerText.text = str(GlobalPlayer.CurrentLife*BattleSystemNode.MultValues)+"/"+str(GlobalPlayer.InitialLife*BattleSystemNode.MultValues)
	$LifePlayerText.position.x = LifePlayerTextInitialPos.x+PlayerSprite.offset.x
	if(PhysicsEnabled):
		if(IsKickedPlayerTime >= 0.0):
			velocity.x = KickedPlayerSpeed*(IsKickedPlayerTime/KickedPlayerTime)
			IsKickedPlayerTime -= delta
			velocity.y = 0.0
		else:
			_move_physics(delta)
			_sword_physics(delta)
		
		move_and_slide()
	else:
		JuiceStretchLogic.stretch_reset()
	if(BattleSystem.CurrentBattleStatus == BattleSystem.BattleStatus.SELECTING):
		global_position.x = lerpf(global_position.x, SelectPosition.x, 10*delta)
		global_position.y = lerpf(global_position.y, SelectPosition.x, 10*delta)
		SwordArea.hide()

func set_enabled(status : bool = true) -> void:
	PhysicsEnabled = status

@export var ScoreTextNode : Node2D

var AlreadyHit : bool = false

func _on_sword_area_area_entered(area: Area2D) -> void:
	if(AlreadyHit && !area.CanBeDoubleHit): return
	if(Dead): return
	PlayerSprite.play("attack")
	
	Camera.Shake(20.0, 10.0)
	Camera.do_close_up()
	BulletPattern.destroy_bullets_visual()
	set_enabled(false)
	ScoreTextNode.draw_score(AmountDealDamage, global_position+Vector2(100, -20))
	BattleSystem.hit_enemy(area, AmountDealDamage)
	AlreadyHit = true
	if(!BattleSystem.KilledEnemyInTurn):
		print("Enemy was damaged!")
		await Global.FrameFreeze(.4, .5)
		print("Frame Freezed")
		if(area.EnemySpriteHit):
			area.EnemieSprite.show()
			area.EnemySpriteHit.hide()
		if(!Dead): BattleSystem.change_select()
	else:
		print("Enemy was killed!")
		if(BattleSystem.FinalBoss):
			await Global.FrameFreeze(.3, .10)
		await Global.FrameFreeze(.2, .9)
		var amountdead : int = 0
		for Enemy in BattleSystem.EnemiesNode.get_children():
			if(Enemy.Dead): amountdead += 1
		BattleSystem.AmountKilledEnemies += 1
		if(!Dead && amountdead >= BattleSystem.EnemiesNode.get_child_count() ):
			if(BattleSystem.CurrentEnemieWave+1 < BattleSystem.EnemieWaveAmount):
				BattleSystem.go_next_enemie_wave()
			else:
				GlobalItemLogic.add_item("neuron")
				BattleSystem.won_batle()
				SwordUseTimer.stop()
				SwordArea.visible = false
				EndedBattle = true
		else:
			BattleSystem.change_select()
	BattleSystem.hide_hitframe()
	BattleSystem.hide_tiny_hitframe()
	Camera.stop_close_up()
	PlayerSprite.play("default")

var Dead : bool = false

func on_death() -> void:
	if(EndedBattle): return
	if(Dead): return
	Dead = true
	PhysicsEnabled = false
	Trail2D.set_gradient(0)
	BulletPattern.pause_bullet_pattern()
	await Global.wait(.6)
	if(!is_inside_tree()): return
	BulletPattern.death_screen_bullets()
	await Global.wait(.3)
	if(!is_inside_tree()): return
	BattleSystem.trigger_death_screen()
	
	GlobalItemLogic.PlayerItems = GlobalItemLogic.PlayerInitialItems.duplicate()
	GlobalPlayer.reset_life()
