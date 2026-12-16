extends Node2D
@export var PrayDialog : DialogicTimeline
@export var FailedEscapeDialog : DialogicTimeline

@export var BattleSystemNode : Node2D

@export var ItemSelectUi : Control

@export var PrayNode : Control

#func _ready() -> void:
#	do_pray()

#func _process(delta: float) -> void:
#	pass

func dialog_ended() -> void:
	Dialogic.timeline_ended.disconnect(dialog_ended)
	BattleSystemNode.EnabledUi = true
	BattleSystemNode.change_fight(false, false)

func do_pray() -> void:
	Global.TryToPray()

func succesful_pray() -> void:
	PrayNode.show_pray()

func failed_pray() -> void:
	Dialogic.start(PrayDialog)
	Dialogic.timeline_ended.connect(dialog_ended)
	BattleSystemNode.EnabledUi = false

func failed_escape() -> void:
	Dialogic.start(FailedEscapeDialog)
	Dialogic.timeline_ended.connect(dialog_ended)
	BattleSystemNode.EnabledUi = false

func do_item_select() -> void:
	ItemSelectUi.set_enabled_state(true)

func _on_button_pray_button_up() -> void:
	do_pray()

func _on_button_item_button_up() -> void:
	do_item_select()


func selected_item(id : int) -> void:
	ItemSelectUi.set_enabled_state(false)
	GlobalItemLogic.use_destroy_item_id(id)
	BattleSystemNode.change_fight(false)

func _selected_item_1() -> void:
	selected_item(0)

func _selected_item_2() -> void:
	selected_item(1)


func _selected_item_3() -> void:
	selected_item(2)

func _selected_item_4() -> void:
	selected_item(3)

func _selected_item_5() -> void:
	selected_item(4)
	


func _on_button_escape_button_up() -> void:
	Global.TryToEscape()
	BattleSystemNode.EnabledUi = false


func _use_pray_item() -> void:
	GlobalItemLogic.use_pray_item()
	BattleSystemNode.EnabledUi = true
	BattleSystemNode.change_fight(false, false)

func _save_pray_item() -> void:
	BattleSystemNode.EnabledUi = true
	BattleSystemNode.change_fight(false, false)
