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

var FoundPlayer : bool = false
var CurrentSpeed : float = 0.0

func _ready() -> void:
	if(get_path() in Global.LastKilledEnemiesNames):
		queue_free()

func _physics_process(delta: float) -> void:
	if(FoundPlayer):
		if(Player.global_position.distance_to(global_position) <= DistanceStartBattlePlayer):
			Global.start_fight([get_path()])
			FoundPlayer = false
		if(Player.global_position.distance_to(global_position) >= MaxDistancePlayer):
			FoundPlayer = false
		CurrentSpeed += Acc*delta
		CurrentSpeed = clampf(CurrentSpeed, InitialSpeed, MaxSpeed)
		var dir = to_local(NavigationAgent.get_next_path_position()).normalized()
		velocity = dir * CurrentSpeed
		move_and_slide()
	else:
		velocity = Vector2(0.0, 0.0)

func make_path(_Player : CharacterBody2D = Player) -> void:
	if(!FoundPlayer): return
	print("recargando path")
	Player = _Player
	NavigationAgent.target_position = Player.global_position

func _on_find_player_area_body_entered(body: Node2D) -> void:
	CooldownAttackTimer.start()
	Player = body
	
func _on_reload_path_timeout() -> void:
	make_path()


func _on_cooldown_attack_timer_timeout() -> void:
	FoundPlayer = true
	make_path(Player)
	ReloadPathTimer.start()
