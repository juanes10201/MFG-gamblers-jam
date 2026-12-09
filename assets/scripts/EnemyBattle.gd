@tool
extends CharacterBody2D

@onready var Player : CharacterBody2D = Global.get_player()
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
 
func _ready() -> void:
	ReloadPathTimer.wait_time = ReloadPathTime
	if(get_path() in Global.LastKilledEnemiesNames):
		queue_free()

var direction : Vector2
var LastDirection : Vector2

@export var ChaseRect : Node
var SpriteNode : AnimatedSprite2D

func _physics_process(delta: float) -> void:
	if(PreviousEnemyType != EnemyType):
		PreviousEnemyType = EnemyType
		for _i in range(EnemyTypesNodes.get_child_count()):
			EnemyTypesNodes.get_child(_i).hide()
		var VisibleSpriteMainNode : Node2D = EnemyTypesNodes.get_child(EnemyType)
		VisibleSpriteMainNode.show()
		SpriteNode = VisibleSpriteMainNode.get_node("MoveSprite")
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
				Global.play_transition("instant_fade")
				await get_tree().create_timer(.3).timeout
				Global.start_fight([get_path()])
				MusicPlayer.go_to_previous_music_type()
				FoundPlayer = false
				ChaseRect.hide()
			if(Player.global_position.distance_to(global_position) >= MaxDistancePlayer):
				MusicPlayer.go_to_previous_music_type()
				FoundPlayer = false
				ChaseRect.hide()
			CurrentSpeed += Acc*delta
			CurrentSpeed = clampf(CurrentSpeed, InitialSpeed, MaxSpeed)
			velocity = direction * CurrentSpeed
			move_and_slide()
		else:
			direction = Vector2(0.0, 0.0)
			velocity = Vector2(0.0, 0.0)
		if(direction != Vector2(0.0, 0.0)):
			LastDirection = direction

func make_path(_Player : CharacterBody2D = Player) -> void:
	if(!Engine.is_editor_hint()):
		if(!FoundPlayer): return
		print("recargando path")
		Player = _Player
		NavigationAgent.target_position = Player.global_position
		direction = to_local(NavigationAgent.get_next_path_position() ).normalized()

func _on_find_player_area_body_entered(body: Node2D) -> void:
	if(!Engine.is_editor_hint()):
		CooldownAttackTimer.start()
		Player = body
		Player.WarningText.show()
		await get_tree().create_timer(.7).timeout
		Player.WarningText.hide()
	
func _on_reload_path_timeout() -> void:
	if(!Engine.is_editor_hint()):
		make_path()


func _on_cooldown_attack_timer_timeout() -> void:
	if(!Engine.is_editor_hint()):
		FoundPlayer = true
		ChaseRect.show()
		MusicPlayer.change_music_type("chase_ambiance")
		make_path(Player)
		ReloadPathTimer.start()
