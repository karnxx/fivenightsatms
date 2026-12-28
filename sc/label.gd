extends TextureRect

func _ready() -> void:
	while true:
		visible = true
		await get_tree().create_timer(1).timeout
		visible = false
		await get_tree().create_timer(0.7).timeout
