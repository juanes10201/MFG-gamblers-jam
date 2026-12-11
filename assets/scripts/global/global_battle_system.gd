extends Node

var PossibleEnemyEncounters : Dictionary[String, Dictionary] = {
	"Regular" : {
		"Path" : "res://assets/scenes/EnemyEncounters/base_enemie_encounter.tscn",
		"Patterns" : ["attack_tutorial", "attack_vertical0"]
	},
	"Double": {
		"Path" : "res://assets/scenes/EnemyEncounters/double_enemie_encounter.tscn",
		"Patterns" : ["attack_vertical1", "attack_vertical2", "attack_vertical0"]
	},
	"Multiple": {
		"Path" : "res://assets/scenes/EnemyEncounters/enemies_multiple_encounter.tscn",
		"Patterns" : ["attack_circle0"]
	}
}

var CurrentEnemyEncounterPath : String = "res://assets/scenes/EnemyEncounters/base_enemie_encounter.tscn"

func start_fight(EnemyId : int, Encounter : String) -> void:
	var _dic_encounter : Dictionary = PossibleEnemyEncounters[Encounter]
	Global.start_fight(EnemyId, _dic_encounter["Path"])
