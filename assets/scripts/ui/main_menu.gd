extends Node2D

@export var game_chapters_paths : Array[Array] = []
@export var menu_pages : Array[Node2D] = []

func start_game(id : int = 0) -> void:
	if(id < game_chapters_paths.size()):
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
