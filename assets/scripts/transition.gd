extends Sprite2D

@onready var AnimPlayer: AnimationPlayer = $TransitionAnimPlayer 

func _ready() -> void:
	if($bgplaceholder):
		$bgplaceholder.hide()

func play(anim : String) -> void:
	AnimPlayer.play(anim)
