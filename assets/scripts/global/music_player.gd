extends Node2D
@export var AllMusicTypes : Dictionary[String, AudioStreamPlayer]
var CurrentMusicType : String = ""
var CurrentlyPlayedSong : AudioStreamPlayer = null
var PreviousMusicType : String = ""

var PausedMusic : bool = false
@export var EnabledMusic : bool = true

func full_reset() -> void:
	for _music in AllMusicTypes:
		AllMusicTypes[_music].stop()
		CurrentlyPlayedSong = null
		CurrentMusicType = ""
		PreviousMusicType = ""

func change_music_type(key : String) -> void:
	#if(!EnabledMusic): return
	resume_music()
	if(CurrentMusicType):
		CurrentlyPlayedSong.stream_paused = false
	if(CurrentMusicType != key):
		PreviousMusicType = CurrentMusicType
		CurrentMusicType = key
		if(CurrentlyPlayedSong):
			CurrentlyPlayedSong.stop()

func go_to_previous_music_type() -> void:
	#if(!EnabledMusic): return
	change_music_type(PreviousMusicType)

func pause_music() -> void:
	#if(!EnabledMusic): return
	if(CurrentlyPlayedSong):
		PausedMusic = true
		CurrentlyPlayedSong.stream_paused = true

func resume_music() -> void:
	#if(!EnabledMusic): return
	if(CurrentlyPlayedSong):
		PausedMusic = false
		CurrentlyPlayedSong.stream_paused = false

func _process(delta: float) -> void:
	#if(!EnabledMusic): return
	if !PausedMusic && (!CurrentlyPlayedSong || !CurrentlyPlayedSong.playing) && CurrentMusicType != "":
		#var _new_stream : AudioStreamPlayer = AllMusicTypes[CurrentMusicType][randi_range(0, AllMusicTypes[CurrentMusicType].size())]
		#_new_stream.play()
		CurrentlyPlayedSong = AllMusicTypes[CurrentMusicType]
		CurrentlyPlayedSong.play()
