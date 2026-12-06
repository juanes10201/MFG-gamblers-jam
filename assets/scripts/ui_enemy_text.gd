extends Control

func set_text(name : String, current_life : int, life : int):
	$EnemyNameText.text = name.to_upper()
	$EnemyLifeText.text = str(current_life) + " /" + str(life)
