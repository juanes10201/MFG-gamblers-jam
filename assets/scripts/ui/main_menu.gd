extends Node2D

@export var game_chapters_paths : Array[Array] = []
@export var menu_pages : Array[Node2D] = []

@export var TransitionNode : Sprite2D

func start_game(id : int = 0) -> void:
	if(id < game_chapters_paths.size()):
		Global.play_transition("instant_fade")
		await get_tree().create_timer(.8).timeout
		Global.change_to_scene(game_chapters_paths[id][1])


func _on_main_menu_button_button_up() -> void:
	start_game(0)

func change_to_ui_page(page : int) -> void:
	for _page in menu_pages:
		_page.hide()
	if(page < menu_pages.size()):
		menu_pages[page].show()

func _ready() -> void:
	change_to_ui_page(0)

func _on_main_menu_button_2_button_up() -> void:
	change_to_ui_page(1)

func _on_game_category_go_back_pressed() -> void:
	change_to_ui_page(0)


func _on_game_category_0_pressed() -> void:
	start_game(0)


func _on_game_category_2_pressed() -> void:
	start_game(1)


func _on_game_category_3_pressed() -> void:
	start_game(2)


func _on_game_category_4_pressed() -> void:
	start_game(3)


func _on_game_category_5_pressed() -> void:
	start_game(4)

func _on_game_category_6_pressed() -> void:
	start_game(5)


func _on_main_menu_button_4_button_up() -> void:
	Global.EasyModeEnabled = !Global.EasyModeEnabled


func _on_main_menu_button_3_button_up() -> void:
	change_to_ui_page(2)


func _on_game_category_go_back_button_up() -> void:
	change_to_ui_page(0)


func _next_language() -> void:
	Global.switch_language()
