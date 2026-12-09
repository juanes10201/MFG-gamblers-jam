@tool
extends Sprite2D

@onready var AnimPlayer: AnimationPlayer = $TransitionAnimPlayer 
@export var AutoPlayAnim : String = "" 

func _ready() -> void:
	if(Engine.is_editor_hint()):
		hide()
	if($bgplaceholder):
		$bgplaceholder.hide()
	if(AutoPlayAnim != ""):
		play(AutoPlayAnim)
	else:
		hide()

func play(anim : String) -> void:
	AnimPlayer.play(anim)
