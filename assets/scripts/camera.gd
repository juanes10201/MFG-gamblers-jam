extends Camera2D

var ShakeRangeStrenght : float = 30.0
var ShakeFade : float = 5.0
var ShakeStrenght : float = 0.0
var rng = RandomNumberGenerator.new()
var ShakeEnabled : bool = true

func _process(delta: float) -> void:
	TickShake(delta)

func Shake(_shakerangestrenght: float, _shakefade: float, _override: bool = false) -> void:
	if(!ShakeEnabled): return
	if(ShakeStrenght < .01 || _override):
		ShakeRangeStrenght = _shakerangestrenght
		ShakeFade = _shakefade
		ShakeStrenght = ShakeRangeStrenght
	else:
		print("Camera Shake invalid because another is already in place")

func TickShake(delta: float) -> void:
	if(!ShakeEnabled): return
	if(ShakeStrenght > 0.01):
		ShakeStrenght = lerpf(ShakeStrenght, 0.0, ShakeFade * delta)
		offset = ApplyShake()
	elif(offset != Vector2.ZERO):
		ShakeStrenght = 0.0
		offset = Vector2.ZERO

func ApplyShake() -> Vector2:
	return Vector2(rng.randf_range(-ShakeStrenght, ShakeStrenght), rng.randf_range(-ShakeStrenght, ShakeStrenght))
