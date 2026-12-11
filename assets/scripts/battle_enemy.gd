extends Area2D
@export var BattleSystemNode : Node2D
@export var Name : String = "Name"
@export var Life : int = 100.0
@onready var Initiallife : int = Life
@export var MoveAttackReference : Marker2D
@onready var SelectPosition : Vector2 = global_position
var Dead : bool = false

@onready var AnimEnemy : AnimationPlayer = $AnimEnemy

func _ready() -> void:
	reload_life_text()

func _process(delta: float) -> void:
	if(BattleSystemNode.CurrentBattleStatus == BattleSystemNode.BattleStatus.SELECTING):
		global_position.x = lerpf(global_position.x, SelectPosition.x, 10*delta)
		global_position.y = lerpf(global_position.y, SelectPosition.y, 10*delta)
	elif(BattleSystemNode.CurrentBattleStatus == BattleSystemNode.BattleStatus.FIGHT):
		global_position.x = lerpf(global_position.x, MoveAttackReference.global_position.x,7*delta)
		global_position.y = lerpf(global_position.y, MoveAttackReference.global_position.y, 7*delta)
@onready var SpriteShard : Node2D = $EnemySprite/ShardEmitter

@onready var LifeText : RichTextLabel = $EnemySprite/LifeText

func on_death() -> void:
	BattleSystemNode.show_hitframe()
	BattleSystemNode.KilledEnemyInTurn = true
	if(LifeText):
		LifeText.hide()
	Dead = true
	await get_tree().create_timer(.2).timeout
	SpriteShard.shatter()
	monitorable = false
	monitoring = false
	#omg he's death. like actually death


func reload_life_text() -> void:
	if(LifeText):
		LifeText.text = str(Life) + "/" + str(Initiallife)

func hit(amount : int) -> void:
	AnimEnemy.play("Hit")
	Life -= amount
	reload_life_text()
	if(Life <= 0):
		on_death()
		await get_tree().create_timer(1.0).timeout
		AnimEnemy.play("Idle")
	else:
		BattleSystemNode.show_tiny_hitframe()
		await get_tree().create_timer(3.0).timeout
		AnimEnemy.play("Idle")
