extends Area2D
@export var Name : String = "Name"
@export var Life : int = 100.0
@onready var Initiallife : int = Life

func hit(amount : int) -> void:
	Life -= amount
	if($LifeText):
		$LifeText.text = str(Life) + " /" + str(Initiallife)
