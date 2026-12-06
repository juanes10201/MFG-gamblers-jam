extends CanvasLayer

@onready var AnimPlayer : AnimationPlayer = $UiAnimPlayer

func _process(delta: float) -> void:
	if(AnimPlayer.current_animation):
		print(AnimPlayer.current_animation)

func play_anim(Anim : String) -> void:
	print("Playing anim: " + str(Anim))
	if(AnimPlayer):
		AnimPlayer.play(Anim)
