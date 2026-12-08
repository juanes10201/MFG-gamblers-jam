extends Node2D
@export var AllMusicTypes : Dictionary[String, AudioStreamPlayer]
var CurrentMusicType : String = ""
var CurrentlyPlayedSong : AudioStreamPlayer = null

func change_music_type(key : String) -> void:
	CurrentMusicType = key
	if(CurrentlyPlayedSong):
		CurrentlyPlayedSong.stop()

func _process(delta: float) -> void:
	if (!CurrentlyPlayedSong || !CurrentlyPlayedSong.playing) && CurrentMusicType != "":
		#var _new_stream : AudioStreamPlayer = AllMusicTypes[CurrentMusicType][randi_range(0, AllMusicTypes[CurrentMusicType].size())]
		#_new_stream.play()
		CurrentlyPlayedSong = AllMusicTypes[CurrentMusicType]
		CurrentlyPlayedSong.play()
