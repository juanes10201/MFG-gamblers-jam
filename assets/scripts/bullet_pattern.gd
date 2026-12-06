@tool
extends Node2D
@export var Bullets : Node2D
@export var AmountBullets : int = 20
@export var TemplateBullet : Node2D 

@export var BulletPatterns : Array[String]
@onready var PatternAnims : AnimationPlayer = $AnimBulletPatterns

@export_tool_button("Setup Bullets", "Callable")
var setup_bullets_action: Callable:
	get: return setup_bullets

func play_random_bullet_pattern() -> void:
	var _pattern_id : int = randf_range(0, BulletPatterns.size()-1)
	play_bullet_pattern(_pattern_id)

func play_bullet_pattern(pattern_id : int) -> void:
	PatternAnims.play(BulletPatterns[pattern_id])

func setup_bullets() -> void:
	print("Setting up bullets...")
	TemplateBullet.hide()
	for Bullet in Bullets.get_children():
		Bullet.free()
	for i in range(AmountBullets):
		var _new_bullet : Node2D = TemplateBullet.duplicate()
		Bullets.add_child(_new_bullet)
		_new_bullet.name = "Bullet_%d" % i
		_new_bullet.owner = get_tree().edited_scene_root
		_new_bullet.show()

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass
