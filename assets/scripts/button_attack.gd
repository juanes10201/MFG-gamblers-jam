extends Button

var MouseEntered : bool = false
@export var BigSize : float = 1.2
@export var VelChangeSize : float = 10.0
@export var VelChangeSizeGoBack : float = 4.0
@export var BattleSystemNode : Node2D

@export var DisableWithUi : bool = true

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	focus_mode = Control.FOCUS_NONE
	if(DisableWithUi): disabled = !BattleSystemNode.EnabledUi
	scale.x = lerpf(scale.x, BigSize if MouseEntered && BattleSystemNode.EnabledUi else 1.0, VelChangeSize*delta if MouseEntered else VelChangeSizeGoBack*delta)
	scale.y = lerpf(scale.y, BigSize if MouseEntered && BattleSystemNode.EnabledUi else 1.0, VelChangeSize*delta if MouseEntered else VelChangeSizeGoBack*delta)

func _on_mouse_entered() -> void:
	MouseEntered = true

func _on_mouse_exited() -> void:
	MouseEntered = false
