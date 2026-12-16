extends Area2D
@export var ShowTileMap : TileMapLayer
@export var ShowEnemy : CharacterBody2D
@export var DisableStartEnemy : bool = true

func _ready() -> void:
	if(DisableStartEnemy && ShowEnemy):
		ShowEnemy.hide()

func _on_body_entered(body: Node2D) -> void:
	if(ShowEnemy):
		ShowEnemy.show()
		ShowEnemy._on_find_player_area_body_entered(body)
	if(ShowTileMap):
		ShowTileMap.enabled = false
