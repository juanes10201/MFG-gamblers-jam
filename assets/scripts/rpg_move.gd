extends CharacterBody2D


@export var WalkSpeed = 300.0
@export var RunSpeed = 450.0
var Running : bool = false

func _physics_process(delta: float) -> void:
	var h_direction := Input.get_axis("ui_left", "ui_right")
	var v_direction := Input.get_axis("ui_up", "ui_down")
	
	var _vel = Vector2(h_direction, v_direction).normalized()
	Running = Input.is_action_pressed("player_run")
	_vel *= WalkSpeed if !Running else RunSpeed
	
	velocity = _vel
	
	move_and_slide()
