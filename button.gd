extends Node3D

@export var dada : Node3D
@export var lorr : int

func _on_area_3d_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
			if lorr == 0:
				dada.doortoggle('l')
			elif lorr == 1:
				dada.doortoggle('r')
#making thsi line to commit like and add changes n all 
