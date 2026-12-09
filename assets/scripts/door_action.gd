extends Node2D

@export var NextSceneString : String

func _on_dialog_area_on_interacted() -> void:
	Global.play_transition("fast_fade_in")
	await get_tree().create_timer(.8).timeout
	Global.change_to_scene(NextSceneString)
