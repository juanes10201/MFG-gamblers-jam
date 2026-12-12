extends Area2D

var Player : CharacterBody2D

func _on_body_entered(body: Node2D) -> void:
	Player = body
	$TimerEnemyGoBack.start()


func _on_timer_enemy_go_back_timeout() -> void:
	Player.DistractedEnemy = true


func _on_body_exited(body: Node2D) -> void:
	Player.DistractedEnemy = false
