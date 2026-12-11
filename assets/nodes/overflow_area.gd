extends Area2D

@export var TpMarker : Marker2D
@export var AllEntrances : Node2D
@export var HideEntrance : Node2D

@export var AmountTimesWork : int = -1

@export var StartCutscene : DialogicTimeline
@export var CutscenePlayerCanMove : bool = false
@export var CutsceneDirectionPlayer : Vector2 = Vector2(1.0, 0.0)
var Player : CharacterBody2D

func tp_player(body : Node2D) -> void:
	if(AllEntrances):
		for _tilemap in AllEntrances.get_children():
			_tilemap.enabled = true
	if(HideEntrance):
		HideEntrance.enabled = false
	body.global_position = TpMarker.global_position

func ended_cutscene() -> void:
	AmountTimesWork = 0
	if(!CutscenePlayerCanMove && Player):
		Player.CanDoInput = true

var StartedCutscene : bool = false

func _on_body_entered(body: Node2D) -> void:
	if(AmountTimesWork == 0): return
	if(StartCutscene && !StartedCutscene):
		StartedCutscene = true
		if(!CutscenePlayerCanMove):
			Player = body
			body.CanDoInput = false
			body.CutscenePlayerRun = true
			body.CutsceneDirection = CutsceneDirectionPlayer
		Dialogic.start_timeline(StartCutscene)
		Dialogic.timeline_ended.connect(ended_cutscene)
	AmountTimesWork -= 1
	tp_player(body)
