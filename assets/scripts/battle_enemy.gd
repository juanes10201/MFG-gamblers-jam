extends Area2D
@export var BattleSystemNode : Node2D
@export var Name : String = "Name"
@export var Life : int = 100.0
@onready var Initiallife : int = Life
@export var MoveAttackReference : Marker2D
@onready var SelectPosition : Vector2 = global_position

func hit(amount : int) -> void:
	Life -= amount
	if($LifeText):
		$LifeText.text = str(Life) + " /" + str(Initiallife)
