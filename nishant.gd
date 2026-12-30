extends TextureRect

@onready var pos = global_position

func _process(delta: float) -> void:
	global_position.x = pos.x + randf_range(-5, 5)
	global_position.y = pos.y + randf_range(-5, 5)
