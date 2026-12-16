extends Node2D

@export var game_chapters_paths : Array[Array] = []
@export var menu_pages : Array[Node2D] = []

@export var TransitionNode : Sprite2D

@onready var InitialCooldownTimer : Timer = $InitialCooldown

func start_game(id : int = 0, force : bool = false) -> void:
	if(!InitialCooldownTimer.is_stopped() && !force): return
	if(id < game_chapters_paths.size()):
		Global.play_transition("instant_fade")
		await Global.wait(.8)
		if(!is_inside_tree()): return
		Global.change_to_scene(game_chapters_paths[id][1])


func _on_main_menu_button_button_up() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	start_game(0)

func change_to_ui_page(page : int, force : bool = false) -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	for _page in menu_pages:
		_page.hide()
	if(page < menu_pages.size()):
		menu_pages[page].show()

func _ready() -> void:
	MusicPlayer.change_music_type("memory_ambiance")
	change_to_ui_page(0, true)

func _on_main_menu_button_2_button_up() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	change_to_ui_page(1)

func _on_game_category_go_back_pressed() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	change_to_ui_page(0)


func _on_game_category_0_pressed() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	start_game(0)


func _on_game_category_2_pressed() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	start_game(1)


func _on_game_category_3_pressed() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	start_game(2)


func _on_game_category_4_pressed() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	start_game(3)


func _on_game_category_5_pressed() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	start_game(4)

func _on_game_category_6_pressed() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	start_game(5)


func _on_main_menu_button_4_button_up() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	Global.EasyModeEnabled = !Global.EasyModeEnabled


func _on_main_menu_button_3_button_up() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	change_to_ui_page(2)


func _on_game_category_go_back_button_up() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	change_to_ui_page(0)


func _next_language() -> void:
	if(!InitialCooldownTimer.is_stopped()): return
	Global.switch_language()


func _on_main_menu_button_5_button_up() -> void:
	start_game(6)
