extends Node

var PossibleEnemyEncounters : Dictionary[String, Dictionary] = {
	"Regular" : {
		"Path" : ["res://assets/scenes/EnemyEncounters/base_enemie_encounter.tscn"],
		"Patterns" : ["attack_tutorial", "attack_vertical0"]
	},
	"Double": {
		"Path" : ["res://assets/scenes/EnemyEncounters/double_enemie_encounter.tscn"],
		"Patterns" : ["attack_vertical1", "attack_vertical2", "attack_vertical0"]
	},
	"Multiple": {
		"Path" : ["res://assets/scenes/EnemyEncounters/enemies_multiple_encounter.tscn"],
		"Patterns" : ["attack_circle0", "attack_circle1", "attack_circle2"]
	},
	"Double2": {
		"Path" : ["res://assets/scenes/EnemyEncounters/double_enemie_encounter2.tscn"],
		"Patterns" : ["attack_vertical1", "attack_vertical2", "attack_vertical0"]
	},
	"Multiple-Half": {
		"Path" : ["res://assets/scenes/EnemyEncounters/enemies_multiple_less_encounter.tscn.tscn"],
		"Patterns" : ["attack_circle0", "attack_circle1"]
	}
}

var CurrentEnemyEncounterPath : Array[String] = ["res://assets/scenes/EnemyEncounters/base_enemie_encounter.tscn"]
var CurrentAttackPattern : Array = []

func start_fight(EnemyId : int, Encounter : String) -> void:
	var _dic_encounter : Dictionary = PossibleEnemyEncounters[Encounter]
	GlobalBattleSystem.CurrentEnemyEncounterPath = _dic_encounter["Path"]
	print("PATTERNS: " +str(_dic_encounter["Patterns"]))
	CurrentAttackPattern = _dic_encounter["Patterns"].duplicate()
	Global.start_fight(EnemyId)
