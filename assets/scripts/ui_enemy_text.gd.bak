extends Control

@onready var InnerText : RichTextLabel = $EnemyNameText
@export var SmallerTextSize : int = 21
@onready var RegularTextSize : int = InnerText.get_theme_font_size("normal_font_size") if InnerText else 0

const MaxCharMakeSmaller = 7

func set_text(name : String, current_life : int, life : int):
	$EnemyNameText.text = name.to_upper()
	$EnemyLifeText.text = str(current_life) + " /" + str(life)
	if(InnerText):
		if(InnerText.text.length() > MaxCharMakeSmaller &&
		InnerText.get_theme_font_size("normal_font_size") != SmallerTextSize):
			InnerText.add_theme_font_size_override("normal_font_size", SmallerTextSize)
		elif(InnerText.text.length() <= MaxCharMakeSmaller && InnerText.get_theme_font_size("normal_font_size") != RegularTextSize):
			InnerText.add_theme_font_size_override("normal_font_size", RegularTextSize)
