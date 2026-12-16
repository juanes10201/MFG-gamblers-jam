extends CharacterBody2D

@export var PhysicsEnabled : bool = true
@export var WalkSpeed = 300.0
@export var MaxRunSpeed = 370.0
@export var AccRunSpeed = 10.0

var Running : bool = false
var VelocityMod : float = 0.0

var LastDirection : Vector2 

@onready var Sprite : AnimatedSprite2D = $MoveSprite 
var direction : Vector2

@export var PlayAmbiance : String = ""

@export var WarningText : Node
@onready var Camera : Camera2D = $Camera2D

@export var CanDoInput : bool = true
var CutsceneDirection : Vector2 = Vector2(1.0, 0.0)
var CutscenePlayerRun : bool = true

var DistractedEnemy : bool = false

func _ready() -> void:
	MusicPlayer.EnabledMusic = true
	WarningText.hide()
	if(PlayAmbiance != ""):
		MusicPlayer.change_music_type(PlayAmbiance)
	if(Global.was_player_cached):
		global_position = Global.player_position
		Global.was_player_cached = false

@onready var PauseMenu : CanvasLayer = $PauseMenu

func flip_pause_state() -> void:
	if(!Global.Paused && !PhysicsEnabled): return
	Global.Paused = !Global.Paused
	if(PauseMenu):
		PauseMenu.visible = Global.Paused

func _physics_process(delta: float) -> void:
	if(Input.is_action_just_pressed("ui_pause")):
		flip_pause_state()
	if(Global.Paused): return
	var h_direction = Input.get_axis("ui_left", "ui_right") if CanDoInput else CutsceneDirection.x
	var v_direction := Input.get_axis("ui_up", "ui_down") if CanDoInput else CutsceneDirection.y
	if(PhysicsEnabled):
		if($Footsteps/FootstepsGpu && !$Footsteps/FootstepsGpu.emitting):
			$Footsteps/FootstepsGpu.emitting = velocity.x >= 0.0 || velocity.y >= 0.0
			var angle := rad_to_deg(velocity.angle())
			$Footsteps/FootstepsGpu.process_material.angle_min = angle+90
			$Footsteps/FootstepsGpu.process_material.angle_max = angle+90
		if(Running):
			Sprite.play_custom_anim_set("run_")
		else:
			Sprite.reset_custom_anim_set()
		direction = Vector2(h_direction, v_direction).normalized()
		Running = Input.is_action_pressed("player_run")
		if(!Running):
			VelocityMod = WalkSpeed
		else:
			VelocityMod += AccRunSpeed
			VelocityMod = clamp(VelocityMod, 0.0, MaxRunSpeed)
		if(direction != Vector2(0.0, 0.0)):
			LastDirection = direction
		
		velocity = direction*VelocityMod
		
		move_and_slide()
	


func _on_footsteps_gpu_finished() -> void:
	pass # Replace with function body.
