extends Node3D

@export var dada : Node3D
@export var lorr : int

var lightpressed = false

func _process(delta: float) -> void:
	if lorr == 0:
		dada.leftlight = lightpressed
	elif lorr == 1:
		dada.rightlight = lightpressed

func _on_area_3d_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and dada.plr.cammode == false:
		if event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
			if lorr == 0:
				dada.doortoggle('l')
			elif lorr == 1:
				dada.doortoggle('r')
			print('ss')

func _on_area_3d_input_event2(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and dada.plr.cammode == false:
		if event.pressed:
			lightpressed = true
			pass

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and dada.plr.cammode == false:
		if !event.pressed:
			lightpressed = false

func _on_area_3d_mouse_exited() -> void:
	if lightpressed and dada.plr.cammode == false:
		lightpressed = false
