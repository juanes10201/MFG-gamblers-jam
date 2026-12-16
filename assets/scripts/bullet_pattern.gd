@tool
extends Node2D
@export var BattleSystemNode : Node2D
@export var DEBUGForceAttackString : String = ""
@export var Bullets : Node2D
@export var AmountBullets : int = 20
@export var TemplateBullet : Node2D 

@export var BulletPatterns : Array
@export var PatternAnims : AnimationPlayer

var Enabled : bool = false

var AttackSpeedScale : float = 1.0

@export_tool_button("Setup Bullets", "Callable")
var setup_bullets_action: Callable:
	get: return setup_bullets

func death_screen_bullets() -> void:
	for Bullet in Bullets.get_children():
		Bullet.move_towards_player()

func pause_bullet_pattern() -> void:
	PatternAnims.pause()

func stop_bullet_pattern() -> void:
	Enabled = false
	PatternAnims.stop()

func destroy_bullets_visual() -> void:
	for Bullet in Bullets.get_children():
		Bullet.destroy_bullet()

@onready var UnplayedBulletPatterns

func play_random_bullet_pattern() -> void:
	if(DEBUGForceAttackString != ""):
		play_bullet_pattern(DEBUGForceAttackString)
		return
	var _pattern_id : int
	var _pattern : String
	if(UnplayedBulletPatterns.size() > 0):
		_pattern_id = randi_range(0, UnplayedBulletPatterns.size()-1)
		_pattern = UnplayedBulletPatterns[_pattern_id]
		UnplayedBulletPatterns.remove_at(_pattern_id)
	else:
		_pattern_id = randi_range(0, BulletPatterns.size()-1)
		_pattern = BulletPatterns[_pattern_id]
	print("Playing bullet pattern: " + str(_pattern))
	play_bullet_pattern(_pattern)

const resting_position : Vector2 = Vector2(9999.0, 9999.0)

func play_bullet_pattern(pattern : String) -> void:
	Enabled = true
	show()
	for Bullet in Bullets.get_children():
		Bullet.show_visual()
		Bullet.global_position = resting_position
	await Global.wait(0.3)
	if(!is_inside_tree()): return
	PatternAnims.play(pattern)
	if(!BattleSystemNode || !BattleSystemNode.EndlessMode):
		PatternAnims.speed_scale = AttackSpeedScale
	if(Global.EasyModeEnabled): PatternAnims.speed_scale *= .8 #_pattern += "_easy"

func setup_bullets() -> void:
	print("Setting up bullets...")
	#TemplateBullet.hide()
	for Bullet in Bullets.get_children():
		Bullet.free()
	var scene_root := get_tree().edited_scene_root
	for i in range(AmountBullets):
		var _new_bullet : Node2D = TemplateBullet.duplicate()
		Bullets.add_child(_new_bullet)
		_new_bullet.name = "Bullet_%d" % i
		_new_bullet.owner = get_tree().edited_scene_root
		_set_owner_recursive(_new_bullet, scene_root)
		_new_bullet.show()

func _set_owner_recursive(node: Node, new_owner: Node) -> void:
	node.owner = new_owner
	for child in node.get_children():
		_set_owner_recursive(child, new_owner)

func _ready() -> void:
	if(!GlobalBattleSystem.CurrentAttackPattern.is_empty()):
		if(GlobalBattleSystem.HasMultiplePatterns):
			BulletPatterns = GlobalBattleSystem.CurrentAttackPattern[0].duplicate()
		else:
			BulletPatterns = GlobalBattleSystem.CurrentAttackPattern.duplicate()
	UnplayedBulletPatterns = BulletPatterns.duplicate()
	setup_bullets()
	if(!Engine.is_editor_hint()):
		TemplateBullet.queue_free()
	stop_bullet_pattern()
	for Bullet in Bullets.get_children():
		Bullet.visible = false if !Engine.is_editor_hint() else true
	TemplateBullet.hide()

func _process(delta: float) -> void:
	if(!Engine.is_editor_hint()):
		if(Enabled):
			Bullets.modulate.a = clamp(modulate.a, .5, 1.0)
			Bullets.modulate.a = 1.0#lerpf(modulate.a, 1.0, delta*20)
		else:
			Bullets.modulate.a = clamp(modulate.a, .0, 0.5)
			Bullets.modulate.a = lerpf(modulate.a, 0.0, delta*2)
	Bullets.modulate.a = 1.0
