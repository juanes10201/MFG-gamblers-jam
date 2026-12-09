extends AnimatedSprite2D

@export var ReplicatedSprite : AnimatedSprite2D

func _process(delta: float) -> void:
	animation = ReplicatedSprite.animation
	frame = ReplicatedSprite.frame
