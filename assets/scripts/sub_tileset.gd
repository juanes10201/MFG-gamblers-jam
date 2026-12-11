extends TileMapLayer

@onready var ParentTileset : TileMapLayer = get_parent()

func _process(delta: float) -> void:
	if(!ParentTileset.enabled): enabled = false
