extends CharacterBody2D

@export var MaxSpeed : float = 350.0
@export var InitialSpeed : float = 150.0
@export var MoveAcc : float = 200.0
var VelocityMod : float = 0.0
@export var PhysicsEnabled : bool = false

func _physics_process(delta: float) -> void:
	if(PhysicsEnabled):
		var h_direction := Input.get_axis("ui_left", "ui_right")
		var v_direction := Input.get_axis("ui_up", "ui_down")
		if(h_direction || v_direction):
			VelocityMod = clamp(VelocityMod, InitialSpeed, MaxSpeed)
			VelocityMod += delta*MoveAcc
		else:
			VelocityMod = lerpf(VelocityMod, 0.0, 5*delta)
	
		var _dir = Vector2(h_direction, v_direction).normalized()
		velocity = VelocityMod*_dir
	
		move_and_slide()

func set_enabled(status : bool = true) -> void:
	PhysicsEnabled = status
