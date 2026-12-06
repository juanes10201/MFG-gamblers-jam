extends Node2D
enum BattleStatus{
	SELECTING,
	FIGHT
}
var CurrentBattleStatus : BattleStatus = BattleStatus.SELECTING
@export var BattleAnim : AnimationPlayer
@export var Player : CharacterBody2D
@export var BulletPattern : Node2D

@export var EnemiesNode : Node2D
@onready var Enemies : Array[Node] = EnemiesNode.get_children()
@export var EnemiesTextUi : Control
@export var PlayerCamera : Camera2D

func change_fight() -> void:
	CurrentBattleStatus = BattleStatus.FIGHT
	BattleAnim.play("ChangeAttack")
	Player.set_enabled(true)
	BulletPattern.play_random_bullet_pattern()
	Player.HitPlayerCooldown.start()

func change_select() -> void:
	CurrentBattleStatus = BattleStatus.SELECTING
	BattleAnim.play("ChangeSelect")
	Player.set_enabled(false)
	BulletPattern.stop_bullet_pattern()

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _button_attack_pressed_up() -> void:
	change_fight()

func hit_enemy(enemy : Area2D, amount_damage : int) -> void:
	enemy.hit(amount_damage)
	change_select()
