extends HSlider

@export var Audio_Bus_Name : String = "Music"

var Audio_Bus_Id : int = -1

func _ready() -> void:
	Audio_Bus_Id = AudioServer.get_bus_index(Audio_Bus_Name)
	min_value = 0.0
	max_value = 1.0
	step = 0.01
	value = db_to_linear(AudioServer.get_bus_volume_db(Audio_Bus_Id))
	value_changed.connect(_on_volume_changed)

func _on_volume_changed(new_value : float) -> void:
	AudioServer.set_bus_mute(Audio_Bus_Id, new_value <= 0.001)
	AudioServer.set_bus_volume_db(Audio_Bus_Id, linear_to_db(maxf(new_value, 0.001)))
