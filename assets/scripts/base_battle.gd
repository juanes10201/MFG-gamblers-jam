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
@export var TooltipText : RichTextLabel

@export_multiline var PossibleTooltipTexts : Array[String] = []
@onready var AllTooltipTexts : Array[String] = PossibleTooltipTexts.duplicate()

func change_fight() -> void:
	CurrentBattleStatus = BattleStatus.FIGHT
	BattleAnim.play("ChangeAttack")
	Player.set_enabled(true)
	BulletPattern.play_random_bullet_pattern()
	Player.HitPlayerCooldown.start()
	
func reload_tooltip_text() -> void:
	TooltipText.show()
	var _tooltip_text : String
	if(PossibleTooltipTexts.size() > 0):
		var _id : int = randf_range(0, PossibleTooltipTexts.size()-1)
		_id = clamp(_id, 0, PossibleTooltipTexts.size()-1)
		_tooltip_text = PossibleTooltipTexts[_id]
		PossibleTooltipTexts.remove_at(_id)
	else:
		var _id : int = randf_range(0, AllTooltipTexts.size()-1)
		_id = clamp(_id, 0, AllTooltipTexts.size()-1)
		_tooltip_text = AllTooltipTexts[_id]
	TooltipText.text = ""
	TooltipText.OgText = _tooltip_text
	TooltipText.animate()

func change_select() -> void:
	TooltipText.hide()
	CurrentBattleStatus = BattleStatus.SELECTING
	BattleAnim.play("ChangeSelect")
	Player.set_enabled(false)
	BulletPattern.stop_bullet_pattern()
	await get_tree().create_timer(1.0).timeout
	reload_tooltip_text()

func _ready() -> void:
	change_select()

func _process(delta: float) -> void:
	pass

func _button_attack_pressed_up() -> void:
	change_fight()

func hit_enemy(enemy : Area2D, amount_damage : int) -> void:
	enemy.hit(amount_damage)
	change_select()
