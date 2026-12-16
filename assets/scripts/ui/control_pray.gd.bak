extends Control

@onready var PrayText : RichTextLabel = $PrayText
@onready var ItemText = PrayText.text 

func _ready() -> void:
	hide()

func show_pray() -> void:
	show()
	PrayText.text = ItemText + str(GlobalItemLogic.LastPrayItem)
	$PrayText2.text = GlobalItemLogic.Items[GlobalItemLogic.LastPrayItem]["description"]


func _on_button_item_pressed() -> void:
	hide()

func _on_button_item_2_pressed() -> void:
	hide()
