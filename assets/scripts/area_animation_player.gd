extends Area2D

@export var AnimPlayer : AnimationPlayer
@export var id : int = 0
@export var OnlyOnce : bool = true
@export var OnlyOnceAllGame : bool = true
var Done : bool = false

func _on_body_entered(body: Node2D) -> void:
	if(OnlyOnceAllGame):
		if(Global.IsAreaDone(id)): return
		Global.AddDoneArea(id)
	if(Done): return
	if(OnlyOnce): Done = true
	AnimPlayer.play("BodyEntered")
