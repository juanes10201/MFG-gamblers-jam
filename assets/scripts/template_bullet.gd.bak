extends Area2D

func _on_body_entered(body: Node2D) -> void:
	body.hitted_player()

func destroy_bullet() -> void:
	if($DestroyParticles):
		$DestroyParticles.emitting = true
		$DestroyParticles.global_position = global_position
		$DestroyParticles.show()
		$Sprite2D.hide()
		$MovingTrailGpu.emitting = false

func show_visual() -> void:
	show()
	$Sprite2D.show()
	if($MovingTrailGpu):
		$MovingTrailGpu.emitting = true

var moving_towards_player : bool = false

@onready var Player : CharacterBody2D = Global.get_player()
func _process(delta: float) -> void:
	monitorable = visible
	monitoring = visible
	if(moving_towards_player):
		global_position.x = lerpf(global_position.x, Player.global_position.x, vel_move_towards_player*delta)
		global_position.y = lerpf(global_position.y, Player.global_position.y, vel_move_towards_player*delta)


@export var vel_move_towards_player : float = 10.0
func move_towards_player(vel : float = vel_move_towards_player):
	if(Player):
		Player = Global.get_player()
	vel_move_towards_player = vel
	moving_towards_player = true
