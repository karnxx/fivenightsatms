extends Camera3D

var activee = false
var currot = 0.0
var angle = 0.0

@export var mangle : float
@export var plangle : float

func _ready() -> void:
	currot = rotation.y
	roteate()

func _process(delta: float) -> void:
	if get_parent().get_parent().plrmoncam == self:
		activee = true
		print('asd')
	else:
		activee = false
	get_node("SpotLight3D").visible = activee

func updrot(vaal):
	rotation.y = currot + deg_to_rad(vaal)

func roteate():
	var twen = create_tween().set_loops()
	twen.set_trans(Tween.TRANS_LINEAR)
	twen.tween_method(updrot, mangle, plangle, 3.0)
	twen.tween_interval(1.4)
	twen.tween_method(updrot, plangle, mangle, 3.0)
	twen.tween_interval(1.4)
