extends CharacterBody2D

@export var PhysicsEnabled : bool = true
@export var WalkSpeed = 300.0
@export var MaxRunSpeed = 370.0
@export var AccRunSpeed = 10.0

var Running : bool = false
var VelocityMod : float = 0.0

var LastDirection : Vector2 

func _ready() -> void:
	if(Global.was_player_cached):
		global_position = Global.player_position
		Global.was_player_cached = false

func _physics_process(delta: float) -> void:
	if(PhysicsEnabled):
		var h_direction := Input.get_axis("ui_left", "ui_right")
		var v_direction := Input.get_axis("ui_up", "ui_down")
		
		var _dir = Vector2(h_direction, v_direction).normalized()
		Running = Input.is_action_pressed("player_run")
		if(!Running):
			VelocityMod = WalkSpeed
		else:
			VelocityMod += AccRunSpeed
			VelocityMod = clamp(VelocityMod, 0.0, MaxRunSpeed)
		
		velocity = _dir*VelocityMod
		
		move_and_slide()
