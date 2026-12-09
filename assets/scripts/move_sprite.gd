extends AnimatedSprite2D

@export var Character : Node2D
@export var CustomAnimsSet : Array[String] = []
var CurrentCustomAnim : String = ""

func play_custom_anim_set(key : String) -> void:
	CurrentCustomAnim = key

func reset_custom_anim_set() -> void:
	CurrentCustomAnim = ""

func _process(delta: float) -> void:
	var _move_prefix : String = ""
	if(Character && "LastDirection" in Character):
		if(Character.LastDirection == Vector2(0.0, 0.0)):
			_move_prefix = "down"
		elif(abs(Character.LastDirection.y) >= abs(Character.LastDirection.x)):
			if(Character.LastDirection.y > 0.0):
				_move_prefix = "down"
			elif(Character.LastDirection.y < 0.0):
				_move_prefix = "up"
		else:
			if(Character.LastDirection.x > 0.0):
				_move_prefix = "right"
			elif(Character.LastDirection.x < 0.0):
				_move_prefix = "left"
		var start_prefix : String = ""
		if(CurrentCustomAnim == ""):
			start_prefix = "move_" if Character.direction != Vector2(0.0, 0.0) else "idle_"
		else:
			start_prefix = CurrentCustomAnim
		if(start_prefix[start_prefix.length()-1] == "_" ):
			if("PhysicsEnabled" in Character && !Character.PhysicsEnabled):
				play("idle_"+_move_prefix)
			if(start_prefix+_move_prefix in sprite_frames.get_animation_names()):
				play(start_prefix+_move_prefix)
			else:
				play("idle_"+_move_prefix)
		else:
			play(start_prefix)
