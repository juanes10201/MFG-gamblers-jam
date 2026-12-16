extends Node

var Items : Dictionary = {}

const ItemsJsonPath : String = "res://assets/json/items.json"

var LastPrayItem : String = ""

var PlayerItems : Array[String] = ["neuron", "neuron", "therapy"]
var PlayerInitialItems : Array[String] = []

func use_destroy_item_id(id : int) -> void:
	use_destroy_item_key(PlayerItems[id])

func use_pray_item() -> void:
	if(LastPrayItem != ""):
		use_destroy_item_key(LastPrayItem)

func use_destroy_item_key(key : String) -> void:
	use_item_key(key)
	remove_item_key(key)

func use_item_key(key : String) -> void:
	var _properties = get_properties_item_key(key)
	if("heal" in _properties):
		print("Added " + str(_properties["heal"]) + " HP")
		GlobalPlayer.add_life(_properties["heal"])
	if("armor" in _properties):
		print("Added " + str(_properties["armor"]) + " Armor")
		GlobalPlayer.add_armor(_properties["armor"])

func get_properties_item_key(key : String) -> Dictionary:
	return Items[key]

func select_pray_item() -> String:
	LastPrayItem = Items.keys()[randi_range(0, Items.size()-1)]
	PlayerItems.append(LastPrayItem)
	return LastPrayItem

func pray_worked() -> void:
	select_pray_item()

func add_item(key : String) -> void:
	PlayerItems.append(key)

func remove_item_key(key : String) -> void:
	PlayerItems.remove_at(PlayerItems.find(key))

func remove_item_id(id : int) -> void:
	PlayerItems.remove_at(id)

func load_items():
	var parsed = Global.load_json(ItemsJsonPath)
	if parsed is Dictionary:
		Items = parsed

func _ready() -> void:
	load_items()
