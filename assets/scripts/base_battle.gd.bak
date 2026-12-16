extends Node2D
enum BattleStatus{
	SELECTING,
	FIGHT
}
@export var EndlessMode : bool = false
var CurrentBattleStatus : BattleStatus = BattleStatus.SELECTING
@export var BattleAnim : AnimationPlayer
@export var Player : CharacterBody2D
@export var BulletPattern : Node2D

var EnemiesNode : Node2D
var Enemies : Array[Node]
@export var EnemiesTextUi : Control
@export var PlayerCamera : Camera2D
@export var TooltipText : RichTextLabel

@export_multiline var PossibleTooltipTexts : Array[String] = []
@onready var AllTooltipTexts : Array[String] = PossibleTooltipTexts.duplicate()

@export var TransitionAnimPlayer : Node2D

@export var BattleTimeProgressBar : ProgressBar
@export var BattleTimer : Timer

@export var death_dialog : DialogicTimeline
@export var won_dialog : DialogicTimeline

var EnabledUi : bool = true

@export var SurviveTime : float = 7.0
@onready var FightTime : float = BattleTimer.wait_time

@export var PlayAmbiance : String = "regular_fight"

@export var UiEnemies : Control
@export var DebugCurrentEnemieEncounter : Array = []

@export var WaveText : RichTextLabel

var AmountKilledEnemies : int = 0

@onready var CurrentEnemieWave : int = GlobalBattleSystem.LastWavePlayer
var EnemieWaveAmount : int = 1

var DoingCutscene : bool = false

@export var MultValues : int = 1

var FinalBoss : bool = false

func play_anim_end(key : String) -> void:
	if($AnimEndCutscene):
		$AnimEndCutscene.play(key)

func load_enemie(path : String) -> void:
	EnemiesNode = load(path).instantiate()
	add_child(EnemiesNode)
	Enemies = EnemiesNode.get_children()
	UiEnemies.Enemies = EnemiesNode.get_children()
	print("SELF: " + str(self))
	for Enemie in Enemies:
		Enemie.BattleSystemNode = self

var EndlessModeWaves : Array[String] = GlobalBattleSystem.PossibleEnemyEncounters.keys()
@onready var EndlessModeWavesQueue : Array[String] = EndlessModeWaves.duplicate()

func load_enemie_wave(arr : Array, id : int) -> void:
	print("Changing to enemie wave: " + str(id))
	if(EndlessMode):
		if(EnemiesNode): EnemiesNode.queue_free()
		if(EndlessModeWavesQueue.size() <= 0):
			EndlessModeWavesQueue = EndlessModeWaves.duplicate()
		var _i : int = randi_range(0, EndlessModeWavesQueue.size()-1)
		var _key : String = EndlessModeWavesQueue[_i]

		var _encounter : Dictionary = GlobalBattleSystem.PossibleEnemyEncounters[_key]

		var _paths : Array = _encounter["Path"]
		var _patterns : Array = _encounter["Patterns"]
		
		var _path_id : int = randi_range(0, _paths.size()-1)

		var _path : String = _paths[_path_id]
		var _selected_patterns : Array = _patterns[_path_id] if _patterns[_path_id] is Array else _patterns
		EndlessModeWavesQueue.remove_at(_i)
		load_enemie(_path)
		BulletPattern.BulletPatterns = _selected_patterns
		BulletPattern.UnplayedBulletPatterns = BulletPattern.BulletPatterns.duplicate()
		AmountKilledEnemies = 0
		return
	else:
		if(arr.size() <= id): return
		load_enemie(arr[id])
	AmountKilledEnemies = 0
	if(GlobalBattleSystem.HasMultiplePatterns):
		BulletPattern.BulletPatterns = GlobalBattleSystem.CurrentAttackPattern[id].duplicate()
		BulletPattern.UnplayedBulletPatterns = BulletPattern.BulletPatterns.duplicate()

func setup_enemies_wave() -> void:
	var _initial_encounter_path : Array = DebugCurrentEnemieEncounter if !DebugCurrentEnemieEncounter.is_empty() else GlobalBattleSystem.CurrentEnemyEncounterPath
	if(EndlessMode):
		EnemieWaveAmount = 99
	else:
		EnemieWaveAmount = _initial_encounter_path.size()
	load_enemie_wave(_initial_encounter_path, CurrentEnemieWave)
	EnemiesNode.modulate.a = 0.0
	WaveText.visible = EnemieWaveAmount > 1
	if(!EndlessMode):
		WaveText.text = "Wave " + str(CurrentEnemieWave+1)+"/"+str(EnemieWaveAmount)
	else:
		WaveText.text = "Wave " + str(CurrentEnemieWave+1)

func go_next_enemie_wave() -> void:
	if(CurrentEnemieWave+1 < EnemieWaveAmount):
		CurrentEnemieWave += 1
		if(!EndlessMode):
			GlobalBattleSystem.LastWavePlayer = CurrentEnemieWave
			GlobalItemLogic.PlayerInitialItems = GlobalItemLogic.PlayerItems.duplicate()
	setup_enemies_wave()
	change_select()

func won_batle() -> void:
	EnabledUi = false
	if(!FinalBoss):
		Dialogic.start(won_dialog)
		var _layout = Dialogic.timeline_ended.connect(ended_dialog_won_battle)
		if(_layout is CanvasLayer):
			_layout.layer = 100
		print("STARTED WON DIALOGUE: " + str(_layout))
		await Global.wait(2.0)
		if(!is_inside_tree()): return
		ended_dialog_won_battle()
		Dialogic.end_timeline()
		play_transition("fade_in_win")
	else:
		#$AnimEndCutscene.start("EndGame")
		play_transition("fade_in_slow")
		await Global.wait(4.0)
		if(!is_inside_tree()): return
		Global.change_to_scene("res://assets/scenes/end_cutscene.tscn")
	BattleEnded = true

func ended_dialog_won_battle() -> void:
	Dialogic.timeline_ended.disconnect(ended_dialog_won_battle)
	Global.return_to_cache_overworld()

func _physics_process(delta: float) -> void:
	if(Input.is_action_just_pressed("ui_reset")):
		Global.restart_battle()

var PlayerDead : bool = false

func trigger_death_screen() -> void:
	play_transition("instant_fade")
	PlayerDead = true
	var _layout = Dialogic.start(death_dialog)
	if(_layout is CanvasLayer):
		_layout.layer = 100
	print("STARTED DEATH DIALOGUE: " + str(_layout) )
	if(!Dialogic.timeline_ended.is_connected(death_screen_end)):
		Dialogic.timeline_ended.connect(death_screen_end)
	await Global.wait(1.5)
	if(!is_inside_tree()): return
	death_screen_end()
	Dialogic.end_timeline()
	EnabledUi = false

func death_screen_end() -> void:
	Dialogic.timeline_ended.disconnect(death_screen_end)
	play_transition("fade_white")
	await Global.wait(1.5)
	if(!is_inside_tree()): return
	Global.restart_battle()

func play_transition(transition : String):
	TransitionAnimPlayer.play(transition)

func change_fight(force : bool = false, PlayerCanFight : bool = false) -> void:
	if(CurrentBattleStatus == BattleStatus.FIGHT && !force): return
	if(PlayerCanFight && Global.LoadTutorial && $TutorialText/AnimTutorial):
		Global.LoadTutorial = false
		$TutorialText.show()
		$TutorialText/AnimTutorial.play("AnimTutorial")
	Player.AlreadyHit = false
	KilledEnemyInTurn = false
	BattleTimer.start()
	CurrentBattleStatus = BattleStatus.FIGHT
	BattleAnim.play("ChangeAttack")
	Player.set_enabled(true)
	Player.PlayerSprite.flip_h = false
	Player.PlayerCanFight = PlayerCanFight
	if(!PlayerCanFight):
		BattleTimer.wait_time = SurviveTime
	else:
		BattleTimer.wait_time = FightTime
	await Global.wait(.2)
	if(!is_inside_tree()): return
	BulletPattern.play_random_bullet_pattern()
	Player.HitPlayerCooldown.start()
	BattleTimer.start()
	
func reload_tooltip_text() -> void:
	BattleTimer.stop()
	TooltipText.show()
	var _tooltip_text : String
	if(PossibleTooltipTexts.size() > 0):
		var _id : int = randf_range(0, PossibleTooltipTexts.size()-1)
		_id = clamp(_id, 0, PossibleTooltipTexts.size()-1)
		_tooltip_text = PossibleTooltipTexts[_id]
		PossibleTooltipTexts.remove_at(_id)
	else:
		var _id : int = randf_range(0, AllTooltipTexts.size()-1)
		_id = clamp(_id, 0, AllTooltipTexts.size()-1)
		_tooltip_text = AllTooltipTexts[_id]
	TooltipText.text = ""
	TooltipText.OgText = _tooltip_text
	TooltipText.animate()

func change_select(force : bool = false) -> void:
	if($TutorialText): $TutorialText.hide()
	if(!DoingCutscene): EnabledUi = true
	Player.HitPlayerCooldown.start()
	Player.PlayerSprite.flip_h = false
	BattleTimer.stop()
	if(CurrentBattleStatus == BattleStatus.SELECTING && !force): return
	TooltipText.hide()
	CurrentBattleStatus = BattleStatus.SELECTING
	BattleAnim.play("ChangeSelect")
	Player.set_enabled(false)
	BulletPattern.stop_bullet_pattern()
	await Global.wait(1.0)
	if(!is_inside_tree()): return
	reload_tooltip_text()

func setup_endless() -> void:
	EnemieWaveAmount = 99
	EndlessMode = true

func _ready() -> void:
	MusicPlayer.full_reset()
	MusicPlayer.EnabledMusic = true
	if($TutorialText): $TutorialText.hide()
	if(EndlessMode): setup_endless()
	setup_enemies_wave()
	if(PlayAmbiance != ""):
		MusicPlayer.change_music_type(PlayAmbiance)
	HitFrameShader.hide()
	play_transition("fade_out")
	change_select(true)

var BattleEnded : bool = false

func _process(delta: float) -> void:
	if(!Dialogic.current_timeline):
		if(BattleEnded):
			BattleEnded = false
			ended_dialog_won_battle()
		if(PlayerDead):
			PlayerDead = false
			death_screen_end()
	if(BattleTimer):
		BattleTimeProgressBar.value = BattleTimer.time_left/BattleTimer.wait_time*100
	if(EnemiesNode):
		EnemiesNode.modulate.a = lerpf(EnemiesNode.modulate.a, 1.0, 2*delta)

func _button_attack_pressed_up() -> void:
	change_fight(false, true)

func hit_enemy(enemy : Area2D, amount_damage : int) -> void:
	enemy.hit(amount_damage)

var KilledEnemyInTurn : bool = false

@export var TinyHitFrameShader : ColorRect
@export var HitFrameShader : ColorRect
func show_tiny_hitframe() -> void:
	TinyHitFrameShader.show()
func hide_tiny_hitframe() -> void:
	TinyHitFrameShader.hide()
func show_hitframe() -> void:
	HitFrameShader.show()
func hide_hitframe() -> void:
	HitFrameShader.hide()

func _on_battle_timer_timeout() -> void:
	if(CurrentBattleStatus == BattleStatus.FIGHT):
		#Player.hitted_player()
		change_select()
