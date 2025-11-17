extends Resource
class_name Item

#Podstawowe
@export var name : String = "Item"
@export var Icon : Texture2D
@export var size : Vector2i = Vector2i(50,50)

#Fill i shader
@export var base_item_cooldown : float = 5.0
@export var fill_min_y : float = 0.0 #.321
@export var fill_max_y : float = 1.0 # 0.613
@export var fill_strength : float = 0.3

func calculated_cooldown(base):
	return base * 0.3
