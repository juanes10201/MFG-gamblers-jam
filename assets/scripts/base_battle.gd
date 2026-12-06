extends Node2D
enum BattleStatus{
	SELECTING,
	FIGHT
}
var CurrentBattleStatus : BattleStatus = BattleStatus.SELECTING
@export var BattleAnim : AnimationPlayer
@export var Player : CharacterBody2D

func change_fight() -> void:
	CurrentBattleStatus = BattleStatus.FIGHT
	BattleAnim.play("ChangeAttack")
	Player.set_enabled(true)

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _button_attack_pressed_up() -> void:
	change_fight()
