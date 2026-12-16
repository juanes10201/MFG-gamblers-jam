extends Node

var DidEndgameCutscene : bool = false

var PossibleEnemyEncounters : Dictionary[String, Dictionary] = {
	"Regular" : {
		"Path" : ["res://assets/scenes/EnemyEncounters/base_enemie_encounter.tscn"],
		"Patterns" : ["attack_tutorial", "attack_vertical0"],
		"CanEscape" : false
	},
	"Double": {
		"Path" : ["res://assets/scenes/EnemyEncounters/double_enemie_encounter.tscn"],
		"Patterns" : ["attack_vertical1", "attack_vertical2", "attack_vertical0"],
		"CanEscape" : false
	},
	"Multiple": {
		"Path" : ["res://assets/scenes/EnemyEncounters/enemies_multiple_encounter.tscn"],
		"Patterns" : ["attack_circle0", "attack_circle1", "attack_circle2"],
		"CanEscape" : false
	},
	"Double2": {
		"Path" : ["res://assets/scenes/EnemyEncounters/double_enemie_encounter2.tscn"],
		"Patterns" : ["attack_vertical1", "attack_vertical2", "attack_vertical0"]
	},
	"Multiple-Half": {
		"Path" : ["res://assets/scenes/EnemyEncounters/enemies_multiple_less_encounter.tscn.tscn"],
		"Patterns" : ["attack_circle0", "attack_circle1"]
	},
	"FinalBoss": {
		"Path" : ["res://assets/scenes/EnemyEncounters/double_enemie_encounter3.tscn","res://assets/scenes/EnemyEncounters/enemies_final_boss.tscn", "res://assets/scenes/EnemyEncounters/enemies_final_boss1.tscn"],
		"Patterns" : [["attack_vertical1", "attack_vertical2", "attack_vertical0"], ["attack_circle0", "attack_circle1", "attack_circle2"],["attack_boss0", "attack_boss1", "attack_boss2", "attack_boss3", "attack_boss4"]],
		"CanEscape" : false
	}
}

var CurrentEnemyEncounterPath : Array = ["res://assets/scenes/EnemyEncounters/base_enemie_encounter.tscn"]
var CurrentAttackPattern : Array = []
var HasMultiplePatterns : bool = false

var LastWavePlayer : int = 0

var PlayerCanEscape : bool = false

func start_fight(EnemyId : int, Encounter : String) -> void:
	var _dic_encounter : Dictionary = PossibleEnemyEncounters[Encounter] if PossibleEnemyEncounters.has(Encounter) else PossibleEnemyEncounters["Regular"]
	CurrentEnemyEncounterPath = _dic_encounter["Path"]
	CurrentAttackPattern = _dic_encounter["Patterns"].duplicate()
	if(_dic_encounter.has("CanEscape")):
		PlayerCanEscape = _dic_encounter["CanEscape"]
	else:
		PlayerCanEscape = true
	HasMultiplePatterns = false
	LastWavePlayer = 0
	GlobalItemLogic.PlayerInitialItems = GlobalItemLogic.PlayerItems.duplicate()
	for pattern in CurrentAttackPattern:
		if(pattern is Array):
			HasMultiplePatterns = true
			break
	Global.start_fight(EnemyId)
