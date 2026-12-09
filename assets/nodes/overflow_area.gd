extends Area2D

@export var TpMarker : Marker2D


func _on_body_entered(body: Node2D) -> void:
	body.global_position = TpMarker.global_position
