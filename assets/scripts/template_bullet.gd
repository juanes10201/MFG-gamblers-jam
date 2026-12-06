extends Area2D

func _on_body_entered(body: Node2D) -> void:
	body.hitted_player()

func destroy_bullet() -> void:
	if($DestroyParticles):
		$DestroyParticles.emitting = true
		$DestroyParticles.global_position = global_position
		$DestroyParticles.show()
		$Sprite2D.hide()
		$MovingTrailGpu.emitting = false

func show_visual() -> void:
	$Sprite2D.show()
	if($MovingTrailGpu):
		$MovingTrailGpu.emitting = true
