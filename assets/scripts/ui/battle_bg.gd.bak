extends Parallax2D

@onready var PossibleBgsNode : Node2D = $PossibleBgs
@export var BattleBgControl : ColorRect

func _ready() -> void:
	if(!BattleBgControl):
		BattleBgControl = PossibleBgsNode.get_child(randi_range(0, PossibleBgsNode.get_child_count()-1))
	for Bg in PossibleBgsNode.get_children():
		Bg.hide()
	BattleBgControl.show()
