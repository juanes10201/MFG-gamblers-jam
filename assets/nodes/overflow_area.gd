extends Area2D

@export var TpMarker : Marker2D
@export var AllEntrances : Node2D
@export var HideEntrance : Node2D

func _on_body_entered(body: Node2D) -> void:
	if(AllEntrances):
		for _tilemap in AllEntrances.get_children():
			_tilemap.enabled = true
	if(HideEntrance):
		HideEntrance.enabled = false
	body.global_position = TpMarker.global_position
