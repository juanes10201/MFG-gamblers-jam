extends Sprite2D

@onready var OverlayParent : Control = get_parent()
@onready var initial_region_rect_size = region_rect.size

func _ready() -> void:
	show()

func _process(delta: float) -> void:
	region_rect.size = initial_region_rect_size*OverlayParent.scale
	global_position = OverlayParent.global_position
