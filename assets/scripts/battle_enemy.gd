extends Area2D
@onready var AllEnemies : Array[Node] = get_parent().get_children()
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

@onready var EnemieSprite : Sprite2D = $EnemySprite
@onready var InitialFpsAnim : float = EnemieSprite.material.get_shader_parameter("fps")
@export var DamagedMaxFsp : float = 9.0

@export var DamagedModulate : Color
@onready var InitialModulate : Color = EnemieSprite.modulate

@export var MainEnemie : bool = false

@onready var EnemySpriteHit : Sprite2D = $EnemySpriteHit

func _ready() -> void:
	play_idle_anim()
	reload_life_text()


func _process(delta: float) -> void:
	if(BattleSystemNode):
		if(MainEnemie):
			monitorable = BattleSystemNode.AmountKilledEnemies >= (AllEnemies.size()-1)
		var _ratio : float = 1.0-(Life/Initiallife)
		if(EnemieSprite):
			EnemieSprite.modulate.r = InitialModulate.r+(DamagedModulate.r-InitialModulate.r)*_ratio
			EnemieSprite.modulate.b = InitialModulate.b+(DamagedModulate.b-InitialModulate.b)*_ratio
			EnemieSprite.modulate.g = InitialModulate.g+(DamagedModulate.g-InitialModulate.g)*_ratio
			#EnemieSprite.modulate.a = InitialModulate.a+(DamagedModulate.a-InitialModulate.a)*_ratio
			
			EnemieSprite.material.set_shader_parameter("fps", InitialFpsAnim+(DamagedMaxFsp-InitialFpsAnim)*_ratio)
		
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
	EnemieSprite.show()
	if(EnemySpriteHit):
		EnemySpriteHit.hide()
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
	if(EnemySpriteHit):
		EnemieSprite.hide()
		EnemySpriteHit.show()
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
