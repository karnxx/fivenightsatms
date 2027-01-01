extends Node3D

var minn = 20
var maxx = -20
var cur = 0
var maxxcaccel = 0.02
var curaccel = 0

var curmoncam

var dada

var worldplr

var worldmode = false
 
var cammode = false:
	set(value):
		if cammode == value:
			return
		cammode = value
		if value == true:
			dada.powerlvldeplete += 1
		else:
			dada.powerlvldeplete -= 1

var activava


func _ready() -> void:
	$Camera3D.make_current()

func _process(delta: float) -> void:
	if get_parent().name == "world":
		dada = get_parent()
	camaccel()
	worldplr = dada.get_node('worldplr')
	activava = worldplr.activava
	if activava:
		cammode = false
		$CanvasLayer/Panel.visible = false
		$CanvasLayer/ColorRect.visible = false
		$CanvasLayer/Panel2.visible = false
		$CanvasLayer/Button.visible = false
		$CanvasLayer/border.visible = false
		$CanvasLayer/outoforder.visible = false
		$CanvasLayer/cursor.visible = true
		var ray = worldplr.get_node("Camera3D/RayCast3D")
		if ray.is_colliding():
			if ray.get_collider().name == "chair":
				if Input.is_action_just_pressed("ui_accept"):
					switchworldmode(false)
			if ray.get_collider().name == 'generator':
				if Input.is_action_pressed("ui_accept"):
					dada.charginggen = true
					worldplr.can_move = false
					dada.busy = true
					dada.current_pwr = minf(dada.current_pwr + (delta * 10), 100)
				elif Input.is_action_just_released("ui_accept") or dada.nishactive:
					dada.busy = false
					worldplr.can_move = true
					dada.charginggen = false
	else:
		$CanvasLayer/border.visible = true
		$CanvasLayer/cursor.visible = false
		$CanvasLayer/Panel.visible = true
		$CanvasLayer/ColorRect.visible = true
		$CanvasLayer/Panel2.visible = true
		$CanvasLayer/Button.visible = true
	if cammode == false and activava == false:
		$Camera3D.make_current()
	if cammode == true and is_instance_valid(dada.plrmoncam):
		dada.plrmoncam.make_current()
	$CanvasLayer/ColorRect.visible = cammode
	$CanvasLayer/Panel2.visible = cammode
	$CanvasLayer/border.visible = cammode
	cam_upds(delta)
	worldplr.get_node('CollisionShape3D').disabled = worldmode

func camaccel():
	if activava:
		return
	if get_viewport().get_mouse_position().x < get_viewport().get_visible_rect().size.x/2:
		if get_viewport().get_mouse_position().x < get_viewport().get_visible_rect().size.x/3:
			curaccel =  ((-get_viewport().get_mouse_position().x + (get_viewport().get_visible_rect().size.x/2))/(get_viewport().get_visible_rect().size.x/2)) * maxxcaccel
		else:
			curaccel = 0
	if get_viewport().get_mouse_position().x > get_viewport().get_visible_rect().size.x/2:
		if get_viewport().get_mouse_position().x > get_viewport().get_visible_rect().size.x * 2/3:
			curaccel =  -((get_viewport().get_mouse_position().x - (get_viewport().get_visible_rect().size.x/2))/(get_viewport().get_visible_rect().size.x/2)) * maxxcaccel
		else:
			curaccel = 0

func cam_upds(delta):
	if activava:
		return
	cur += curaccel
	if cur < deg_to_rad(maxx):
		cur = deg_to_rad(maxx)
	elif cur > deg_to_rad(minn):
		cur = deg_to_rad(minn)
	$Camera3D.rotation.y = move_toward($Camera3D.rotation.y, cur, delta)

func _on_panel_mouse_entered() -> void:
	if activava:
		return
	cammode = !cammode

func switchworldmode(val):
	worldmode = val
	if val == true:
		worldplr.get_node('Camera3D').make_current()
		worldplr.activava = true
		worldplr.global_position = dada.get_node('worldplrspawn').global_position
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		cammode = false
	elif val == false:
		$Camera3D.make_current()
		worldplr.activava = false
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_button_pressed() -> void:
	switchworldmode(true)
