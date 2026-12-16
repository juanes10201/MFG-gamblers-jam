extends Node

@onready var LoadTutorial : bool = true#!OS.has_feature("editor")

@export var EasyModeEnabled : bool = false

var return_overworld_scene: String = ""
var was_player_cached : bool = false
var player_position : Vector2 = Vector2()

var config = ConfigFile.new()
const SAVE_GAME_PATH = "user://savegame.save"

var DialoguesIdEnabled : Array[bool] = []
var DialogueLevelId : int = 0

const BattleScene : String = "res://assets/scenes/base_battle.tscn"

var LastKilledEnemiesNames : Array[int] = [] 

var UseBorder : bool = true

var DoneAreas : Array[int] = []

var OpenedLockDoor : bool = false

enum ALL_DIRECTIONS{
	up,
	down,
	right,
	left,
	center,
	determine,
	none
}

var Paused : bool = false

var Language : String = "en"

const MainMenuPath : String = "res://assets/scenes/main_menu.tscn"

func switch_language() -> void:
	if(Language == "en"): Language = "es"
	else: Language = "en"
	TranslationServer.set_locale(Language)

func GoToMainMenu() -> void:
	change_to_scene(MainMenuPath)

func AddDoneArea(id : int) -> void:
	DoneAreas.append(id)

func IsAreaDone(id : int) -> bool:
	return DoneAreas.has(id)


func load_json(path : String):
	var file := FileAccess.open(path, FileAccess.READ)
	if !file:
		print("Items file not found")
		return
	var parsed = JSON.parse_string(file.get_as_text())
	return parsed

func start_fight(encounter_id : int) -> void:
	GlobalPlayer.CurrentArmor = 0
	LastKilledEnemiesNames.append(encounter_id)
	cache_overworld_scene_path()
	change_to_scene(BattleScene)
	
func change_to_scene(path : String) -> void:
	Global.Paused = false
	get_tree().change_scene_to_file(path)

func play_transition(key : String) -> void:
	var _transition : Node2D = get_group_node("UiTransition")
	if(_transition):
		_transition.play(key)

func cache_overworld_scene_path() -> void:
	if(!get_tree().current_scene): return
	return_overworld_scene = get_tree().current_scene.scene_file_path
	var _player : CharacterBody2D = get_player()
	was_player_cached = _player != null
	player_position = _player.global_position if _player else Vector2(0.0,0.0)

func return_to_cache_overworld() -> void:
	print("Returning to overworld: ")
	print("Killed enemies: " + str(LastKilledEnemiesNames))
	get_tree().change_scene_to_file(return_overworld_scene)

func _ready() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	TranslationServer.set_locale("en")

func IfPlayedFirstTime() -> bool:
	loadgamedata()
	var playedbefore = get_value("Game", "PlayedBefore")
	if(playedbefore == "true"):
		return true
	else:
		config.set_value("Game", "PlayedBefore", "true")
	return false

func set_save_value(Category : String, id : String, Val):
	print("Set " + str(Category) + " id: " + id + " to val: " + str(Val))
	config.set_value(Category, id, Val)
	writegamedata()

func set_config_value(id : String, Val) -> void:
	set_save_value("Config", id, Val)

func get_value(sc: String, id : String):
	if(config.has_section_key(sc, id) && config.get_value(sc, id) != null):
		return config.get_value(sc, id)
	else: return null

func get_config_value(id : String):
	return get_value("Config", id)

func writegamedata() -> void:
	config.save(SAVE_GAME_PATH)
	print("Saved game data!")

func _setup_default_value(sc : String, id : String, val) -> void:
	if(get_value(sc, id) == null):
		print("Setup var " + id + " to " + str(val))
		config.set_value(sc, id, val)

func setup_default_values() -> void:
	#_setup_default_value("Config", "Example1", 0)
	writegamedata()

func play_function_node_group(group : String, function : String, additional_argument) -> void:
	if(additional_argument):
		get_group_node(group).call(function, additional_argument)
	else:
		get_group_node(group).call(function)

var _cache_player : CharacterBody2D
func get_player():
	#if(_cache_player): return _cache_player
	if(get_tree()):
		var Players = get_tree().get_nodes_in_group("Player") if get_tree().get_nodes_in_group("Player").size() else null
		if(Players):
			if(Players.size() == 1): return Players[0]
			else:
				for Player in Players:
					if("IsMainPlayer" in Player && Player.IsMainPlayer):
						_cache_player = Player
						return Player
	else:
		print("WARNING: Tried loading Player before the scene is loaded.")

func get_group_node(Group : String):
	if(get_tree()):
		var GroupTile = get_tree().get_nodes_in_group(Group)[0] if get_tree().get_nodes_in_group(Group).size() else null
		return GroupTile
	else:
		print("WARNING: Tried loading Group Node '" + Group + "' before the scene is loaded.")

func loadgamedata() -> void:
	var err = config.load(SAVE_GAME_PATH)
	if(err == OK):
		#Here put values given savefile
		pass
	setup_default_values()
	print("loaded game saved data!")

func SaveJsonFile(Location : String, Data) -> void:
	var file := FileAccess.open(Location, FileAccess.WRITE)
	file.store_string(JSON.stringify(Data, "\t"))

#region FrameFreeze
var FrameFreezeEnabled : bool = false
func FrameFreeze(TimeScale, duration):
	if(!FrameFreezeEnabled):
		FrameFreezeEnabled = true
		Engine.time_scale = TimeScale
		await(get_tree().create_timer(duration * TimeScale).timeout)
		Engine.time_scale = 1
		FrameFreezeEnabled = false
#endregion

func restart_scene() -> void:
	get_tree().reload_current_scene()

func restart_battle() -> void:
	restart_scene()

const EscapeMinChance : int = 11
const EscapeMaxChance : int = 5
var EscapeChance = -1

func EscapeBattle() -> void:
	play_transition("fade_in_fight")
	await get_tree().create_timer(.7).timeout
	return_to_cache_overworld()

func IncrementEscapeChances() -> void:
	if(EscapeChance == -1):
		EscapeChance = EscapeMinChance
	else:
		EscapeChance -= 1
	EscapeChance = clamp(EscapeChance, EscapeMinChance, EscapeMaxChance)

func TryToEscape() -> void:
	#Aca poner el sonido
	#await get_tree().create_timer(.7).timeout
	var Chance : int = randi_range(1, EscapeChance)
	print("Tried to Escape: ")
	print("Actual Chances: 1/" + str(EscapeChance))
	print("Your funny numer: " + str(Chance))
	if(Chance == EscapeChance-1 && EscapeChance != -1):
		EscapeChance = -1
		EscapeBattle()
	else:
		IncrementEscapeChances()
		get_group_node("PrayItemLogic").failed_escape()
		print("Failed, but your chances now are: " + str(EscapeChance))

const PrayWorstOdds : int = 6
const PrayBestOdds : int = 2
const PrayLowLifeThreshold : int = 40
const PrayLowLifeMult : float = 0.2

var PrayChance : int = PrayWorstOdds

func wait(seconds : float) -> bool:
	if(!is_inside_tree()): return false
	await get_tree().create_timer(seconds).timeout
	return is_inside_tree()

func IncrementPrayChances() -> void:
	PrayChance = clampi(PrayChance - 1, PrayBestOdds, PrayWorstOdds)

func SuccesfulPray() -> void:
	var _pray_node = get_group_node("PrayItemLogic")
	if(_pray_node):
		_pray_node.succesful_pray()

func TryToPray() -> void:
	#await get_tree().create_timer(.7).timeout
	var odds : int = PrayChance
	if(GlobalPlayer.CurrentLife <= PrayLowLifeThreshold):
		odds = maxi(1, roundi(odds * PrayLowLifeMult))
	var roll : int = randi_range(1, odds)
	print("Chances: 1/", odds, " | salió: ", roll)
	if(roll == 1):
		PrayChance = PrayWorstOdds
		GlobalItemLogic.pray_worked()
		SuccesfulPray()
	else:
		IncrementPrayChances()
		get_group_node("PrayItemLogic").failed_pray()
		print("Falló, ahora 1/", PrayChance)
