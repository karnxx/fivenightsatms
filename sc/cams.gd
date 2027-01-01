extends Camera3D

var activee = false
var currot 
var camcurrot 

var angle = 0.0

var outtaorder = false

@export var mangle : float
@export var plangle : float

@onready var cube = $Sketchfab_Scene/Sketchfab_model/eee178455bf643b4be579c44662c1a71_fbx/RootNode/Cube_002

@export var room : String

var offset = 0.0

func _ready() -> void:
	currot = rotation.y
	camcurrot = $Sketchfab_Scene.global_rotation.y
	offset = cube.global_rotation.y - global_rotation.y
	roteate()

func _process(_delta: float) -> void:
	if get_parent().get_parent().plrmoncam == self:
		activee = true
		if outtaorder and get_parent().get_parent().plr.cammode == true:
			get_parent().get_parent().plr.get_node('CanvasLayer/outoforder').visible = true
		else:
			get_parent().get_parent().plr.get_node('CanvasLayer/outoforder').visible = false
	else:
		activee = false
	if get_parent().get_parent().get_node('plr').cammode == false:
		$SpotLight3D.visible = false
	else:
		$SpotLight3D.visible = true
	get_node("SpotLight3D").visible = activee
	$Sketchfab_Scene.visible = !activee
	$Sketchfab_Scene.global_rotation.y = camcurrot
	cube.global_rotation.y = global_rotation.y + offset

func updrot(vaal):
	rotation.y = currot + deg_to_rad(vaal)

func roteate():
	var twen = create_tween().set_loops()
	twen.set_trans(Tween.TRANS_LINEAR)
	twen.tween_method(updrot, mangle, plangle, 3.0)
	twen.tween_interval(1.4)
	twen.tween_method(updrot, plangle, mangle, 3.0)
	twen.tween_interval(1.4)
