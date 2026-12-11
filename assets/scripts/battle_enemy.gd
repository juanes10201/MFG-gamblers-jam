extends Area2D
var BattleSystemNode : Node2D = null
@export var Name : String = "Name"
@export var Life : int = 100.0
@onready var Initiallife : int = Life
@export var MoveAttackReference : Marker2D
@onready var SelectPosition : Vector2 = global_position
var Dead : bool = false

@onready var AnimEnemy : AnimationPlayer = $AnimEnemy
@export var IdleAnim : String = "Idle"

@export var CanBeDoubleHit : bool = false

@export var MinAnimSpeed : float = .5
@export var MaxAnimSpeed : float = 1.0

func _ready() -> void:
	play_idle_anim()
	reload_life_text()


func _process(delta: float) -> void:
	if(BattleSystemNode):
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
	if($EnemySpriteShadow):
		$EnemySpriteShadow.modulate.a = .1
	#omg he's death. like actually death

func play_idle_anim() -> void:
	AnimEnemy.play(IdleAnim)
	AnimEnemy.speed_scale = randf_range(MinAnimSpeed, MaxAnimSpeed)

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
		play_idle_anim()
	else:
		BattleSystemNode.show_tiny_hitframe()
		await get_tree().create_timer(3.0).timeout
		play_idle_anim()
