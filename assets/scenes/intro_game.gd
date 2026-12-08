extends Node2D

var CurrentDialogue : int = 0
@export_multiline var DialogueTexts : Array[String]


@export var Dialogue : DialogicTimeline
func _ready() -> void:
	Dialogic.start(Dialogue)
	Dialogic.timeline_ended.connect(ended_dialog)
#	show()
#	render_dialogue()

func ended_dialog() -> void:
	pass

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
