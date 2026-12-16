@tool
extends CharacterBody2D

var Enabled : bool = true

@onready var Player : CharacterBody2D = Global.get_player()
@export var EnemyEncounterId : int = 0
@export var EnemyEncounter : String = "Regular"
@export var NavigationAgent : NavigationAgent2D

@export var MaxSpeed : float = 400.0
@export var Acc : float = 10.0
@export var InitialSpeed : float = 100.0
@onready var ReloadPathTimer : Timer = $ReloadPathTimer

@onready var CooldownAttackTimer : Timer = $CooldownAttackTimer

@export var MaxDistancePlayer : float = 200.0
@export var DistanceStartBattlePlayer : float = 10.0

@export var ReloadPathTime : float = .7 

@export var EnemyType : int = 0
@export var DetectDirection : int = 0

var FoundPlayer : bool = false
var CurrentSpeed : float = 0.0

@export var EnemyTypesNodes : Node2D

var PreviousEnemyType : int = -1.0
var PreviousDetectDirection : int = -1

@export var ChasingShaderStrength : float = 4.865
@onready var DefaultShaderStrength : float = 1.0
 
@export var DragMovement : bool = false

@export var WaitTimeAttack : float = .7

func _ready() -> void:
	ReloadPathTimer.wait_time = ReloadPathTime
	if(!Engine.is_editor_hint() && CurrentTimeShowAttackSign == 0.0): CurrentTimeShowAttackSign = .7
	if(EnemyEncounterId in Global.LastKilledEnemiesNames):
		queue_free()

var direction : Vector2
var LastDirection : Vector2

@export var ChaseRect : Node
var SpriteNode : AnimatedSprite2D

@export var TrailNode : Node2D
@export var TrailSprite : AnimatedSprite2D

@export var DragMovementCooldown : float = 0.5
var CurrentDragMovement : float = 0.0

var MaxShake : float = 10.0
var MinShake : float = 5.0

@onready var Parent : Node = get_parent()

@export var PlayerZoomMult : float = 1.0

@export var TimeShowAttackSign : float = .7
@onready var CurrentTimeShowAttackSign : float = TimeShowAttackSign

@export var DistractedPosMarker : Marker2D
@export var DistractedDistanceWork : float = 200.0
@export var DistractedDistanceEnd : float = -1.0

@export var PlayCutscene : AnimationPlayer

var StartedFight : bool = false

var ChaseEffectsActive : bool = false

func start_fight() -> void:
	if(StartedFight): return
	StartedFight = true
	Global.play_transition("instant_fade")
	await Global.wait(.3)
	if(!is_inside_tree()): return
	GlobalBattleSystem.start_fight(EnemyEncounterId, EnemyEncounter)
	#MusicPlayer.change_music_type("memory_ambiance")
	Player.WarningText.hide()
	FoundPlayer = false
	if(PlayerZoomMult != 0.0):
		Player.Camera.zoom /= PlayerZoomMult
	ChaseRect.hide()

func player_entered() -> void:
	if(PlayerZoomMult != 0.0):
		Player.Camera.zoom *= PlayerZoomMult
	if(WaitTimeAttack <= 0.0):
		PlayerIn = true
		ChaseEffectsActive = false
	else:
		CooldownAttackTimer.start()
	#Player.WarningText.show()
	if(!Engine.is_editor_hint()):
		CurrentTimeShowAttackSign = TimeShowAttackSign
	await Global.wait(WaitTimeAttack)
	if(!is_inside_tree()): return
	#Player.WarningText.hide()
	
	ChaseRect.show()
	MusicPlayer.change_music_type("chase_ambiance")
	make_path(Player)
	ReloadPathTimer.start()

func _physics_process(delta: float) -> void:
	if(Global.Paused): return
	if(!Enabled): return
	if(!visible || (Parent is Node2D && !Parent.visible)): return
	if(PlayerIn):
		if(CurrentTimeShowAttackSign > 0.0):
			CurrentTimeShowAttackSign -= delta
		Player.WarningText.visible = CurrentTimeShowAttackSign > 0.0
	if(PlayerIn && !FoundPlayer && Player.global_position.distance_to(global_position) < MaxDistancePlayer):
		player_entered()
		#Distracted = false
		FoundPlayer = true
	if(PreviousEnemyType != EnemyType):
		PreviousEnemyType = EnemyType
		for _i in range(EnemyTypesNodes.get_child_count()):
			EnemyTypesNodes.get_child(_i).hide()
		var VisibleSpriteMainNode : Node2D = EnemyTypesNodes.get_child(EnemyType)
		VisibleSpriteMainNode.show()
		SpriteNode = VisibleSpriteMainNode.get_node("MoveSprite")
		TrailSprite.sprite_frames = SpriteNode.sprite_frames
		TrailNode.MainSprite = SpriteNode
	if(PreviousDetectDirection != DetectDirection):
		PreviousDetectDirection = DetectDirection
		if(DetectDirection == 0):
			LastDirection = Vector2(0.0, 1.0)
		elif(DetectDirection == 1):
			LastDirection = Vector2(1.0, 0.0)
		elif(DetectDirection == 2):
			LastDirection = Vector2(0.0, -1.0)
		elif(DetectDirection == 3):
			LastDirection = Vector2(-1.0, 0.0)
	$FindPlayerArea.rotation_degrees = DetectDirection*90.0
	if(!Engine.is_editor_hint()):
		SpriteNode.material.set_shader_parameter("strength", ChasingShaderStrength if FoundPlayer else DefaultShaderStrength)
		if(FoundPlayer):
			if(Player.global_position.distance_to(global_position) <= DistanceStartBattlePlayer):
				if(PlayCutscene):
					PlayCutscene.play("InteractEnemie")
					Enabled = false
				else:
					start_fight()
			if(!Distracted && Player.global_position.distance_to(global_position) >= MaxDistancePlayer) || (DistractedPosMarker && Distracted && DistractedDistanceEnd != -1.0 && global_position.distance_to(DistractedPosMarker.global_position) <= DistractedDistanceEnd):
				#MusicPlayer.change_music_type()
				MusicPlayer.change_music_type("memory_ambiance")
				Player.WarningText.hide()
				FoundPlayer = false
				Player.Camera.zoom /= PlayerZoomMult
				ChaseRect.hide()
			if(Distracted && !ChaseEffectsActive):
				ChaseEffectsActive = true
				if(PlayerZoomMult != 0.0):
					Player.Camera.zoom /= PlayerZoomMult
				ChaseRect.hide()
				MusicPlayer.change_music_type("memory_ambiance")
			if(!DragMovement):
				CurrentSpeed += Acc*delta
			else:
				CurrentSpeed -= Acc*delta
				CurrentDragMovement -= delta
				if(CurrentDragMovement <= 0.0):
					CurrentSpeed = MaxSpeed
					CurrentDragMovement = DragMovementCooldown
					var _shake : float = MinShake+(MaxShake-MinShake)*(global_position.distance_to(Player.global_position)/MaxDistancePlayer)
					Player.Camera.Shake(_shake, 10.0, true)
			CurrentSpeed = clampf(CurrentSpeed, InitialSpeed, MaxSpeed)
			velocity = direction * CurrentSpeed
			move_and_slide()
			if(direction.y <= 0.0):
				DetectDirection = 2
			elif(direction.y > 0.0):
				DetectDirection = 3
			elif(direction.x > 0.0):
				DetectDirection = 3
			else:
				DetectDirection = 1
		else:
			direction = Vector2(0.0, 0.0)
			velocity = Vector2(0.0, 0.0)
		if(direction != Vector2(0.0, 0.0)):
			LastDirection = direction

var Distracted : bool = false

func make_path(_Player : CharacterBody2D = Player) -> void:
	if(!Engine.is_editor_hint()):
		if(!FoundPlayer): return
		print("recargando path")
		Player = _Player
		if(DistractedPosMarker && (Player.DistractedEnemy || Distracted) && (Player.global_position.distance_to(global_position) <= DistractedDistanceWork || Distracted)):
			Distracted = true
			PlayerIn = false
			NavigationAgent.target_position = DistractedPosMarker.global_position
		else:
			NavigationAgent.target_position = Player.global_position
		direction = to_local(NavigationAgent.get_next_path_position() ).normalized()

func _on_find_player_area_body_entered(body: Node2D) -> void:
	if(!Player.DistractedEnemy && !Engine.is_editor_hint()):
		PlayerIn = true
		Distracted = false
		ChaseEffectsActive = false
		Player = body
	
func _on_reload_path_timeout() -> void:
	if(!Engine.is_editor_hint()):
		make_path()

var PlayerIn : bool = false

func _on_cooldown_attack_timer_timeout() -> void:
	if(!Engine.is_editor_hint()):
		PlayerIn = true
		Distracted = false
		ChaseEffectsActive = false

func _on_find_player_area_body_exited(body: Node2D) -> void:
	if(!Engine.is_editor_hint()):
		PlayerIn = false
