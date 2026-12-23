extends Node3D

var min = 20
var max = -20
var cur = 0
var maxcaccel = 0.02
var curaccel = 0

var curmoncam

var dada

var cammode = false

func _ready() -> void:
	$Camera3D.make_current()

func _process(delta: float) -> void:
	if get_parent().name == "world":
		dada = get_parent()
	camaccel()
	if cammode == false:
		$Camera3D.make_current()
	if cammode == true:
		dada.plrmoncam.make_current()
	cam_upds(delta)

func camaccel():
	if get_viewport().get_mouse_position().x < get_viewport().get_visible_rect().size.x/2:
		if get_viewport().get_mouse_position().x < get_viewport().get_visible_rect().size.x/3:
			curaccel =  ((-get_viewport().get_mouse_position().x + (get_viewport().get_visible_rect().size.x/2))/(get_viewport().get_visible_rect().size.x/2)) * maxcaccel
		else:
			curaccel = 0
	if get_viewport().get_mouse_position().x > get_viewport().get_visible_rect().size.x/2:
		if get_viewport().get_mouse_position().x > get_viewport().get_visible_rect().size.x * 2/3:
			curaccel =  -((get_viewport().get_mouse_position().x - (get_viewport().get_visible_rect().size.x/2))/(get_viewport().get_visible_rect().size.x/2)) * maxcaccel
		else:
			curaccel = 0
	print(curaccel)

func cam_upds(delta):
	cur += curaccel
	if cur < deg_to_rad(max):
		cur = deg_to_rad(max)
	elif cur > deg_to_rad(min):
		cur = deg_to_rad(min)
	$Camera3D.rotation.y = move_toward($Camera3D.rotation.y, cur, delta)

func _on_panel_mouse_entered() -> void:
	cammode = !cammode
