extends Node

var MaxLife : int = 100.0
@onready var CurrentLife : int = MaxLife
@onready var InitialLife : int = CurrentLife
var InitialFightLife : int = -1

var MaxArmor : int = 15
var CurrentArmor : int = 0

func add_life(amount : int) -> void:
	CurrentLife += amount
	CurrentLife = clamp(CurrentLife, 0, MaxLife)

func add_armor(amount : int) -> void:
	CurrentArmor = amount
	CurrentArmor = clamp(CurrentArmor, 0, MaxArmor)

func reset_life() -> void:
	CurrentLife = MaxLife
