extends Node2D
@onready var BattleSystemNode : Node2D = Global.get_group_node("BattleSystemNode")
@export var CutsceneTimeline : DialogicTimeline
@export var GainTimeline : DialogicTimeline

@export var WaitTimeTimeline : float = 2.0

@export var LifeText : RichTextLabel
var ChangeLifeTextColor : bool = false

func _ready() -> void:
	if(BattleSystemNode):
		if(BattleSystemNode.EndlessMode):
			queue_free()
			return
		GlobalPlayer.CurrentLife = GlobalPlayer.MaxLife
		BattleSystemNode.MultValues = 100
		BattleSystemNode.FinalBoss = true
		BattleSystemNode.EnabledUi = false
		BattleSystemNode.DoingCutscene = true
		if(GlobalBattleSystem.DidEndgameCutscene):
			dialog_ended()
		else:
			await Global.wait(WaitTimeTimeline)
			if(!is_inside_tree()): return
			BattleSystemNode.play_anim_end("Initial")
			Dialogic.timeline_ended.connect(dialog_ended)
			Dialogic.start_timeline(CutsceneTimeline)
	#print("A: " + str(BattleSystemNode))

func dialog_ended() -> void:
	Dialogic.timeline_ended.disconnect(dialog_ended)
	BattleSystemNode.DoingCutscene = false
	BattleSystemNode.play_anim_end("End")
	if(!GlobalBattleSystem.DidEndgameCutscene):
		await Global.wait(1.0)
		if(!is_inside_tree()): return
		Dialogic.timeline_ended.connect(dialog_ended_gain)
		Dialogic.start_timeline(GainTimeline)
		GlobalBattleSystem.DidEndgameCutscene = true

func dialog_ended_gain() -> void:
	Dialogic.timeline_ended.disconnect(dialog_ended)
	BattleSystemNode.EnabledUi = true
	LifeText.add_theme_color_override("default_color", Color.WHITE)
	LifeText.add_theme_color_override("normal_font_size", 105)

#func _process(delta: float) -> void:
	#if(ChangeLifeTextColor):
	#	var _color : Color = LifeText.get_theme_color_override("default_color")
	#	_color
