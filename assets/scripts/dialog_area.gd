extends Area2D
signal OnInteracted

var PlayerEntered : bool = false
var DoingDialog : bool = false
@export var DialogicAction : DialogicTimeline
var TimesDone : int = 0
@export var AllowPlayerMove : bool = false
@onready var Player : CharacterBody2D = Global.get_player()
@onready var CooldownDialog : Timer = $CooldownDialog
@export var PauseAnimPlayer : AnimationPlayer
@export var InteractAudio : AudioStreamPlayer

func _ready() -> void:
	if(!InteractAudio &&  $AudioInteract):
		InteractAudio = $AudioInteract

func _process(delta: float) -> void:
	if(!DoingDialog && PlayerEntered && Input.is_action_just_pressed("ui_accept")) && (!CooldownDialog || CooldownDialog.is_stopped()):
		start_dialog()

func _on_body_entered(body: Node2D) -> void:
	PlayerEntered = true

func _on_body_exited(body: Node2D) -> void:
	PlayerEntered = false

func dialog_ended() -> void:
	Dialogic.timeline_ended.disconnect(dialog_ended)
	if(PauseAnimPlayer): PauseAnimPlayer.play()
	DoingDialog = false
	if(Player && !AllowPlayerMove):
		Player.PhysicsEnabled = true
	if(CooldownDialog):
		CooldownDialog.start()
	print("Dialog has ended")

func start_dialog(Dialog : DialogicTimeline = DialogicAction) -> void:
	if(!Dialog): Dialog = DialogicAction
	if(InteractAudio):
		InteractAudio.play()
	if(PauseAnimPlayer):
		PauseAnimPlayer.pause()
	emit_signal("OnInteracted")
	print("Started dialog; Action: " + str(Dialog))
	if(Player):
		if(!AllowPlayerMove):
			Player.PhysicsEnabled = false
	DoingDialog = true
	TimesDone += 1
	if(Dialog):
		Dialogic.start(Dialog)
		Dialogic.timeline_ended.connect(dialog_ended)
