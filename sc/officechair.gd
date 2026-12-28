extends Area3D

var mousethere = false

func _on_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	pass # Replace with function body.

func _on_mouse_entered() -> void:
	mousethere = true

func _on_mouse_exited() -> void:
	mousthere = false
