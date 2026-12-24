extends Button

@export var cam : Camera3D

func _pressed() -> void:
	if cam is Camera3D:
		cam.make_current()
	get_parent().get_parent().get_parent().get_parent().plrmoncam = cam
