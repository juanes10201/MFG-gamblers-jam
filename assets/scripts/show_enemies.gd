extends Node2D

@onready var _previous_visible : bool = visible

#func _process(delta: float) -> void:
#	if(_previous_visible != visible):
#		_previous_visible = visible
#		for enemie in get_children():
#			if(enemie.is_in_group("OverworldEnemy")):
#				enemie.player_entered()
