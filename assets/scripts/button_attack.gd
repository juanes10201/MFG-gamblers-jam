extends Button

var MouseEntered : bool = false
@export var BigSize : float = 1.2
@export var VelChangeSize : float = 10.0
@export var VelChangeSizeGoBack : float = 4.0

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	scale.x = lerpf(scale.x, BigSize if MouseEntered else 1.0, VelChangeSize*delta if MouseEntered else VelChangeSizeGoBack*delta)
	scale.y = lerpf(scale.y, BigSize if MouseEntered else 1.0, VelChangeSize*delta if MouseEntered else VelChangeSizeGoBack*delta)
	print(MouseEntered)

func _on_mouse_entered() -> void:
	MouseEntered = true

func _on_mouse_exited() -> void:
	MouseEntered = false
