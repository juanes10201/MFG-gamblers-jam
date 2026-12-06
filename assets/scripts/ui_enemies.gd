extends Control

const max_amount_names : int = 3
@export var EnemiesNode : Node2D
@onready var Enemies : Array[Node] = EnemiesNode.get_children()

func _process(delta: float) -> void:
	set_enemies_node_text(Enemies)

func set_enemies_node_text(nodes : Array[Node]):
	for i in range(get_children().size()):
		if(i >= nodes.size()):
			get_child(i).hide()
		else:
			get_child(i).show()
			get_child(i).set_text(nodes[i].Name, nodes[i].Life, nodes[i].Initiallife)

func set_enemies_text(status : Array[Array]):
	for i in range(status.size()):
		if(i >= max_amount_names): return
		get_child(i).set_text(status[0], status[1], status[1])
