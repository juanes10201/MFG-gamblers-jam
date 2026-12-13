extends TileMapLayer

func _ready() -> void:
	if(Global.OpenedLockDoor): queue_free()
