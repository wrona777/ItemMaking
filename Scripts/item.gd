extends Control

@export var item : Item

@onready var item_icon = $itemIcon

func _ready() -> void:
	if item:
		item_setter()

func item_setter() -> void:
	item_icon.size = item.size
	item_icon.texture = item.Icon
