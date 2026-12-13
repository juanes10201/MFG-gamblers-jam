extends Control

@export var ButtonsNode : Control
@export var BattleSystemNode : Node2D

func set_enabled_state(state : bool) -> void:
	visible = state
	if(state):
		BattleSystemNode.EnabledUi = false
		redraw_items()

func format_text(button : Button, properties : Dictionary) -> void:
	var Text : RichTextLabel = button.get_node("Text")
	print(Text)
	if(Text):
		Text.text = properties["name"] + ": " + properties["description-short"]
		if("heal" in properties):
			Text.text += " +" + str(int(properties["heal"])) + " HP"
		if("armor" in properties):
			Text.text += " +" + str(int(abs(properties["armor"]))) + " resisted damage per hit"

func redraw_items() -> void:
	var _range : int = ButtonsNode.get_child_count()
	for _i in range(0, _range):
		var _button : Button = ButtonsNode.get_child(_i)
		if(_i >= GlobalItemLogic.PlayerItems.size()):
			_button.hide()
			continue
		_button.show()
		var _item_key : String = GlobalItemLogic.PlayerItems[_i]
		var _properties : Dictionary = GlobalItemLogic.get_properties_item_key(_item_key)
		format_text(_button, _properties)
		
func _ready() -> void:
	set_enabled_state(false)
	redraw_items()

func _process(delta: float) -> void:
	pass
