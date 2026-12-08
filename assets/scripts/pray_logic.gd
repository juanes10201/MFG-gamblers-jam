extends Node2D
@export var PrayDialog : DialogicTimeline
@export var BattleSystemNode : Node2D

#func _ready() -> void:
#	do_pray()

#func _process(delta: float) -> void:
#	pass

func dialog_ended() -> void:
	BattleSystemNode.EnabledUi = true
	BattleSystemNode.change_fight(false, false)

func do_pray() -> void:
	Dialogic.start(PrayDialog)
	Dialogic.timeline_ended.connect(dialog_ended)
	BattleSystemNode.EnabledUi = false

func do_item_select() -> void:
	pass

func _on_button_pray_button_up() -> void:
	do_pray()

func _on_button_item_button_up() -> void:
	do_item_select()
