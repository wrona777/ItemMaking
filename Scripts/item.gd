extends Control

@export var item : Item

@onready var item_icon = $itemIcon
@onready var cooldown_timer = $CooldownTimer

var shader_mat: ShaderMaterial

func _ready() -> void:
	if item:
		item_setter()
		_start_cooldown()

func item_setter() -> void:
	item_icon.size = item.size
	item_icon.texture = item.Icon
	shader_mat = item_icon.material as ShaderMaterial
	
	if shader_mat:
		shader_mat.set_shader_parameter("progress", 0.0)
		shader_mat.set_shader_parameter("fill_min_y", item.fill_min_y)
		shader_mat.set_shader_parameter("fill_max_y", item.fill_max_y)
		shader_mat.set_shader_parameter("fill_strength", item.fill_strength)

func _start_cooldown() -> void:
	if item == null or shader_mat == null:
		return

	cooldown_timer.wait_time = item.calculated_cooldown(item.base_item_cooldown)
	cooldown_timer.start()
	shader_mat.set_shader_parameter("progress", 0.0)

func _stop_cooldown() -> void:
	if cooldown_timer:
		cooldown_timer.stop()
	
	shader_mat.set_shader_parameter("progress", 0.0)

func _process(_delta: float) -> void:
	if shader_mat == null or cooldown_timer.is_stopped():
		return

	var total = cooldown_timer.wait_time
	var left = cooldown_timer.time_left
	var progress = 1.0 - (left / total)

	shader_mat.set_shader_parameter("progress", clampf(progress, 0.0, 1.0))

func _on_cooldown_timer_timeout() -> void:
	_use_item_effect()
	_start_cooldown()

func _use_item_effect() -> void:
	print("esSa")
