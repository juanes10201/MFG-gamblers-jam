extends RichTextLabel
@onready var InitialText : String = text

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	text = tr(InitialText)
	if(Global.Language == "en"):
		text += " Enabled" if Global.EasyModeEnabled else " Disabled"
	else:
		text += " Activado" if Global.EasyModeEnabled else " Desabilitado"
