extends Node3D

var leftdoor = true
var rightdoor = true

var leftlight := false:
	set(value):
		if leftlight == value:
			return
		
		leftlight = value
		if value == true:
			powerlvldeplete += 1
		else:
			powerlvldeplete -= 1

var rightlight := false:
	set(value):
		if rightlight == value:
			return
		
		rightlight = value
		if value == true:
			powerlvldeplete += 1
		else:
			powerlvldeplete -= 1

var current_pwr = 100

var powerlvldeplete = 1

@onready var plrmoncam = $"camerasys/1A"

var plr
var worldplr

var busy = false

var charginggen = false

var ondooright
var ondoorleft

var leftanimpos
var rightanimpos

var plrcanbenishanthed = false
var nishactive = false
var nishpos


func _ready() -> void:
	plr = get_node('plr')
	worldplr = get_node('worldplr')

func _process(delta: float) -> void:
	$SpotLight3D2.visible = leftlight
	$SpotLight3D2.visible = leftlight
	$SpotLight3D3.visible = rightlight
	$animpos/ishanl0/OmniLight3D.visible = leftlight
	$animpos/ishanl1/OmniLight3D.visible = leftlight
	$animpos/ishanr0/OmniLight3D.visible = rightlight
	$animpos/ishanr1/OmniLight3D.visible = rightlight
	
	if current_pwr > 0:
		current_pwr -= powerlvldeplete * 1.25 * delta
	if current_pwr <= 0:
		if not leftdoor:
			doortoggle("l")
		if not rightdoor:
			doortoggle("r")
		leftlight = false
		rightlight = false
	
	nish_proc()

func animenter(who, side, pos):
	if who.name == "ISHAN":
		if side == "l":
				ondoorleft = who
				if pos == 0:
					$animpos/ishanl0.show()
					leftanimpos = 0
				elif pos == 1:
					leftanimpos = 1
					$animpos/ishanl0.hide()
					$animpos/ishanl1.show()
					who.canscare = true
					get_tree().create_timer(5).timeout.connect(scare.bind(who))
				if pos == -1:
					$animpos/ishanl1.visible = false
					ondoorleft = null
					leftanimpos = null
		if side == "r":
				ondooright = who
				if pos == 0:
					rightanimpos = 0
					$animpos/ishanr0.show()
				elif pos == 1:
					rightanimpos = 1
					$animpos/ishanr0.hide()
					$animpos/ishanr1.show()
					who.canscare = true
					get_tree().create_timer(5).timeout.connect(scare.bind(who))
				if pos == -1:
					$animpos/ishanr1.visible = false
					ondooright = null
					rightanimpos = null

func scare(who):
	if !who.canscare:
		return
	if who.name == "ISHAN":
		if plr.worldmode and !plr.inworldoffice:
			who.retreat()
			return
		var seen = preload("res://sc/ishanscare.tscn").instantiate()
		plr.get_node('CanvasLayer').add_child(seen)

func doortoggle(which):
	if current_pwr <= 0:
		if which == 'l':
			if leftdoor == false:
				leftdoor = true
				$AnimationPlayer.play("left_door_open")
				powerlvldeplete -= 1
		elif which == 'r':
			if rightdoor == false:
				rightdoor = true
				$AnimationPlayer.play("right_door_open")
				powerlvldeplete -= 1
		return
	if which == 'l':
		if leftdoor == false:
			leftdoor = true
			$AnimationPlayer.play("left_door_open")
			powerlvldeplete -= 1
		elif leftdoor == true:
			leftdoor = false
			$AnimationPlayer.play("left_door_close")
			powerlvldeplete += 1
	elif which == 'r':
		if rightdoor == false:
			rightdoor = true
			$AnimationPlayer.play("right_door_open")
			powerlvldeplete -= 1
		elif rightdoor == true:
			rightdoor = false
			$AnimationPlayer.play("right_door_close")
			powerlvldeplete += 1

func _on_nishanth_scare_body_entered(body: Node3D) -> void:
	if body.name == "worldplr":
		plrcanbenishanthed = true
		get_tree().create_timer(randf_range(0.5,4)).timeout.connect(get_nishanthed)

func camblur(room):
	var roms = []
	for i in $camerasys.get_children():
		if i.room == room:
			i.outtaorder = true
			roms.append(i)
	await get_tree().create_timer(10).timeout
	for i in roms:
		i.outtaorder = false

func _on_nishanth_scare_body_exited(body: Node3D) -> void:
	if body.name == "worldplr":
		plrcanbenishanthed = false

func get_nishanthed():
	if nishactive or !plrcanbenishanthed:
		return
	$nishanth_scare/AudioStreamPlayer3D.play()
	var twen = create_tween()
	twen.tween_property(worldplr.get_node('Camera3D'), "fov", 65, 0.5)
	await get_tree().create_timer(0.9).timeout
	nishactive = true
	busy = true
	nishpos = worldplr.global_position
	
	get_tree().create_timer(4).timeout.connect(stopnish)

func nish_proc():
	if not nishactive:
		return
	if worldplr.global_position != nishpos or charginggen:
		nishkill()

func nishkill():
	nishactive = false
	busy = false
	var nishpng = preload("res://nishant.tscn").instantiate()
	$plr/CanvasLayer.add_child(nishpng)

func stopnish():
	nishactive = false
	busy = false
	var twen = create_tween()
	twen.tween_property(worldplr.get_node('Camera3D'), "fov", 75, 0.5)

func _on_spot_light_3d_2_visibility_changed() -> void:
	if $SpotLight3D2.visible:
		if ondoorleft != null and ondoorleft.name == "ISHAN":
			ondoorleft.flas()

func _on_spot_light_3d_3_visibility_changed() -> void:
	if $SpotLight3D3.visible:
		if ondooright != null and ondooright.name == "ISHAN":
			ondooright.flas()
