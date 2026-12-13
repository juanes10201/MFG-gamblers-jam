extends TextureButton
@onready var MainMenuText : RichTextLabel = $Text
@onready var SpriteSelected : Sprite2D = $SpriteSelected

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	SpriteSelected.visible = is_hovered()
