extends Node2D
enum BattleStatus{
	SELECTING,
	FIGHT
}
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

func load_enemie_wave(arr : Array, id : int) -> void:
	print("Changing to enemie wave: " + str(id))
	if(arr.size() <= id): return
	load_enemie(arr[id])
	AmountKilledEnemies = 0
	if(GlobalBattleSystem.HasMultiplePatterns):
		BulletPattern.BulletPatterns = GlobalBattleSystem.CurrentAttackPattern[id].duplicate()
		BulletPattern.UnplayedBulletPatterns = BulletPattern.BulletPatterns.duplicate()

func setup_enemies_wave() -> void:
	var _initial_encounter_path : Array = DebugCurrentEnemieEncounter if !DebugCurrentEnemieEncounter.is_empty() else GlobalBattleSystem.CurrentEnemyEncounterPath
	EnemieWaveAmount = _initial_encounter_path.size()
	load_enemie_wave(_initial_encounter_path, CurrentEnemieWave)
	EnemiesNode.modulate.a = 0.0
	WaveText.visible = EnemieWaveAmount > 1
	WaveText.text = "Wave " + str(CurrentEnemieWave+1)+"/"+str(EnemieWaveAmount)

func go_next_enemie_wave() -> void:
	if(CurrentEnemieWave+1 < EnemieWaveAmount):
		CurrentEnemieWave += 1
		GlobalBattleSystem.LastWavePlayer = CurrentEnemieWave
		GlobalItemLogic.PlayerInitialItems = GlobalItemLogic.PlayerItems.duplicate()
	setup_enemies_wave()
	change_select()

func won_batle() -> void:
	EnabledUi = false
	if(!FinalBoss):
		Dialogic.start(won_dialog)
		Dialogic.timeline_ended.connect(ended_dialog_won_battle)
		play_transition("fade_in_win")
	else:
		#$AnimEndCutscene.start("EndGame")
		play_transition("fade_in_slow")
		await get_tree().create_timer(4.0).timeout
		Global.change_to_scene("res://assets/scenes/end_cutscene.tscn")
		

func ended_dialog_won_battle() -> void:
	Dialogic.timeline_ended.disconnect(ended_dialog_won_battle)
	Global.return_to_cache_overworld()

func _physics_process(delta: float) -> void:
	if(Input.is_action_just_pressed("ui_reset")):
		Global.restart_battle()

func trigger_death_screen() -> void:
	play_transition("instant_fade")
	Dialogic.start(death_dialog)
	Dialogic.timeline_ended.connect(death_screen_end)
	EnabledUi = false

func death_screen_end() -> void:
	Dialogic.timeline_ended.disconnect(death_screen_end)
	play_transition("fade_white")
	await get_tree().create_timer(1.5).timeout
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
	await get_tree().create_timer(.2).timeout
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
	await get_tree().create_timer(1.0).timeout
	reload_tooltip_text()

func _ready() -> void:
	if($TutorialText): $TutorialText.hide()
	setup_enemies_wave()
	if(PlayAmbiance != ""):
		MusicPlayer.change_music_type(PlayAmbiance)
	HitFrameShader.hide()
	play_transition("fade_out")
	change_select(true)

func _process(delta: float) -> void:
	BattleTimeProgressBar.value = BattleTimer.time_left/BattleTimer.wait_time*100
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
