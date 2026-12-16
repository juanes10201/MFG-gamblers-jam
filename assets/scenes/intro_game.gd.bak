extends Node2D

var CurrentDialogue : int = 0
@export_multiline var DialogueTexts : Array[String]


@export var Dialogue : DialogicTimeline

@export var CharacterDialogue : DialogicTimeline
@export var DialogueNextScenePath : String = ""

func _ready() -> void:
	$AudioFrutiger.play()
	MusicPlayer.pause_music()
	#MusicPlayer.change_music_type("frutiger_intro")
	if(Dialogue):
		Dialogic.start(Dialogue)
		Dialogic.timeline_ended.connect(ended_dialog)
#	show()
#	render_dialogue()

func ended_dialog() -> void:
	if($TimerWaitEnd): $TimerWaitEnd.start()

func do_character_dialogue() -> void:
	Dialogic.start(CharacterDialogue)
	Dialogic.timeline_ended.connect(end_character_dialogue)
	$CanvasLayer/IntroAnim.pause()

func end_character_dialogue() -> void:
	$CanvasLayer/IntroAnim.play()

#func _process(delta: float) -> void:
#	$textNext.text = DialogueTexts[CurrentDialogue]
#	$textPrev.text = DialogueTexts[CurrentDialogue-1] if CurrentDialogue > 0 else ""
#	if($CooldownNextText.is_stopped() && Input.is_action_just_pressed("ui_click")):
#		CurrentDialogue += 1
#		render_dialogue()


#func render_dialogue() -> void:
#	$AnimationPlayer.stop()
#	$AnimationPlayer.play("IntroDialog")
#	$CooldownNextText.start()


func _on_timer_wait_end_timeout() -> void:
	Global.change_to_scene(DialogueNextScenePath)
