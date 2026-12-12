extends Node2D
@export var NextScenePath : String = ""

func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("ui_accept")):
		hide()
		Global.change_to_scene(NextScenePath)
