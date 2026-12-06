extends Node2D

@onready var Parent = get_parent()
@onready var InitialIndex : int = Parent.z_index 
@onready var Player : CharacterBody2D = Global.get_player()

func _process(delta: float) -> void:
	if(!Player): Player = Global.get_player()
	if(Player):
		Parent.z_index = InitialIndex-1 if Player.global_position.y > global_position.y else InitialIndex
			
