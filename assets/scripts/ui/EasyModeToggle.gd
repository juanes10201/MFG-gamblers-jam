extends RichTextLabel
@onready var InitialText : String = text

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	text = InitialText
	text += " Enabled" if Global.EasyModeEnabled else " Disabled"
