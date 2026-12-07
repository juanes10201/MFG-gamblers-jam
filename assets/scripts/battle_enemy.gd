extends Area2D
@export var BattleSystemNode : Node2D
@export var Name : String = "Name"
@export var Life : int = 100.0
@onready var Initiallife : int = Life
@export var MoveAttackReference : Marker2D
@onready var SelectPosition : Vector2 = global_position

func _process(delta: float) -> void:
	if(BattleSystemNode.CurrentBattleStatus == BattleSystemNode.BattleStatus.SELECTING):
		global_position.x = lerpf(global_position.x, SelectPosition.x, 10*delta)
		global_position.y = lerpf(global_position.y, SelectPosition.y, 10*delta)
	elif(BattleSystemNode.CurrentBattleStatus == BattleSystemNode.BattleStatus.FIGHT):
		global_position.x = lerpf(global_position.x, MoveAttackReference.global_position.x,7*delta)
		global_position.y = lerpf(global_position.y, MoveAttackReference.global_position.y, 7*delta)

func hit(amount : int) -> void:
	Life -= amount
	if($LifeText):
		$LifeText.text = str(Life) + " /" + str(Initiallife)
