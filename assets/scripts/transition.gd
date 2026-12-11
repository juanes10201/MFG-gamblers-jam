@tool
extends Sprite2D

@onready var AnimPlayer: AnimationPlayer = $TransitionAnimPlayer 
@export var AutoPlayAnim : String = "" 

func _ready() -> void:
	if(Engine.is_editor_hint()):
		self_modulate.a = 0.0
	else:
		self_modulate.a = 1.0
	if($bgplaceholder):
		$bgplaceholder.hide()
	if(AutoPlayAnim != ""):
		play(AutoPlayAnim)
	else:
		hide()

func play(anim : String) -> void:
	AnimPlayer.play(anim)
