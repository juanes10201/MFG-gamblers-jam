extends Node2D

@export var NextSceneString : String

func _on_dialog_area_on_interacted() -> void:
	Global.play_transition("fast_fade_in")
	await Global.wait(.8)
	if(!is_inside_tree()): return
	Global.change_to_scene(NextSceneString)
