extends Button

var MouseEntered : bool = false
@export var BigSize : float = 1.2
@export var VelChangeSize : float = 10.0
@export var VelChangeSizeGoBack : float = 4.0
@export var BattleSystemNode : Node2D

@export var DisableWithUi : bool = true

@export var DisableFightCustomVariables : Array[String]

const MaxCharMakeSmaller = 25

@export var InnerText : RichTextLabel

@export var SmallerTextSize : int = 23
@onready var RegularTextSize : int = InnerText.get_theme_font_size("normal_font_size") if InnerText else 0

func _process(delta: float) -> void:
	focus_mode = Control.FOCUS_NONE
	if(InnerText):
		print(MaxCharMakeSmaller)
		if(InnerText.text.length() > MaxCharMakeSmaller &&
		InnerText.get_theme_font_size("normal_font_size") != SmallerTextSize):
			InnerText.add_theme_font_size_override("normal_font_size", SmallerTextSize)
		elif(InnerText.text.length() <= MaxCharMakeSmaller && InnerText.get_theme_font_size("normal_font_size") != RegularTextSize):
			InnerText.add_theme_font_size_override("normal_font_size", RegularTextSize)
	if(DisableWithUi):
		disabled = !BattleSystemNode.EnabledUi
	if(DisableFightCustomVariables.size() > 0):
		for var_name in DisableFightCustomVariables:
			if(var_name in GlobalBattleSystem):
				var _val = GlobalBattleSystem.get(var_name)
				if(!_val):
					disabled = true
					$OverlayButton.modulate.a = .2
	if(!disabled):
		scale.x = lerpf(scale.x, BigSize if MouseEntered && (BattleSystemNode.EnabledUi || !DisableWithUi) else 1.0, VelChangeSize*delta if MouseEntered else VelChangeSizeGoBack*delta)
		scale.y = lerpf(scale.y, BigSize if MouseEntered && (BattleSystemNode.EnabledUi || !DisableWithUi) else 1.0, VelChangeSize*delta if MouseEntered else VelChangeSizeGoBack*delta)

func _on_mouse_entered() -> void:
	MouseEntered = true

func _on_mouse_exited() -> void:
	MouseEntered = false
