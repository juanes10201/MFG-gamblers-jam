@tool
extends Node2D
@export var Bullets : Node2D
@export var AmountBullets : int = 20
@export var TemplateBullet : Node2D 

@export var BulletPatterns : Array[String]
@export var PatternAnims : AnimationPlayer

var Enabled : bool = false

@export_tool_button("Setup Bullets", "Callable")
var setup_bullets_action: Callable:
	get: return setup_bullets

func pause_bullet_pattern() -> void:
	PatternAnims.pause()

func stop_bullet_pattern() -> void:
	Enabled = false
	PatternAnims.stop()

func destroy_bullets_visual() -> void:
	for Bullet in Bullets.get_children():
		Bullet.destroy_bullet()

func play_random_bullet_pattern() -> void:
	var _pattern_id : int = ceil(randf_range(0, BulletPatterns.size()-1))
	play_bullet_pattern(_pattern_id)

func play_bullet_pattern(pattern_id : int) -> void:
	Enabled = true
	show()
	for Bullet in Bullets.get_children():
		Bullet.show_visual()
	print("Playing anim: " + str(BulletPatterns[pattern_id]))
	var anim := PatternAnims.get_animation(str(BulletPatterns[pattern_id]))
	print("largo: ", anim.length, " | speed: ", PatternAnims.speed_scale, " | activo: ", PatternAnims.active)
	for t in anim.get_track_count():
		print(anim.track_get_path(t), " enabled=", anim.track_is_enabled(t), " keys=", anim.track_get_key_count(t))
		for k in anim.track_get_key_count(t):
			print("   t=", anim.track_get_key_time(t, k), " v=", anim.track_get_key_value(t, k))

	await get_tree().create_timer(0.3).timeout
	print("Bullet_0 pos tras 0.3s: ", Bullets.get_node("Bullet_0").position)
	PatternAnims.play(str(BulletPatterns[pattern_id]))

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
	setup_bullets()
	if(!Engine.is_editor_hint()):
		TemplateBullet.queue_free()
	stop_bullet_pattern()

func _process(delta: float) -> void:
	if(Enabled):
		Bullets.modulate.a = clamp(modulate.a, .5, 1.0)
		Bullets.modulate.a = 1.0#lerpf(modulate.a, 1.0, delta*20)
	else:
		Bullets.modulate.a = clamp(modulate.a, .0, 0.5)
		Bullets.modulate.a = lerpf(modulate.a, 0.0, delta*2)
