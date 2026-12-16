extends Area2D

@export var AnimPlayer : AnimationPlayer
@export var id : int = 0
@export var OnlyOnce : bool = true
@export var OnlyOnceAllGame : bool = true
var Done : bool = false
@export var Anim : String = "BodyEntered"
@export var ShowBody : Node2D

@export var PlayerZoomMult : float = 1.0

func _on_body_entered(body: Node2D) -> void:
	print("Playing Anim: " + str(Anim))
	if(ShowBody):
		if(ShowBody is TileMapLayer):
			ShowBody.enabled = true
		if(ShowBody.is_in_group("OverworldEnemy")):
			ShowBody.player_entered()
		ShowBody.show()
	if(OnlyOnceAllGame):
		if(Global.IsAreaDone(id)): return
		Global.AddDoneArea(id)
	if(Done): return
	if(OnlyOnce): Done = true
	if(PlayerZoomMult != 0.0):
		body.Camera.zoom *= PlayerZoomMult
	if(AnimPlayer):
		AnimPlayer.play(Anim)
