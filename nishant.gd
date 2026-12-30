extends TextureRect

@onready var pos = global_position

func _ready() -> void:
	$sound.playing = true

func _process(_delta: float) -> void:
	global_position.x = pos.x + randf_range(-5, 5)
	global_position.y = pos.y + randf_range(-5, 5)

func end():
	var twen = create_tween()
	twen.tween_property($ColorRect.material, "shader_parameter/outer_radius", 0.0, 1)
	await twen.finished
	await get_tree().create_timer(2).timeout
	get_tree().reload_current_scene()
