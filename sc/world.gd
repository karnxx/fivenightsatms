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

func _ready() -> void:
	plr = get_node('plr')

func _process(delta: float) -> void:
	$SpotLight3D2.visible = leftlight
	$SpotLight3D3.visible = rightlight
	
	current_pwr -= powerlvldeplete * 0.8333 * delta
	if current_pwr == 0:
		if not leftdoor:
			doortoggle("r")
		if not rightdoor:	
			doortoggle("r")
		leftlight = false
		rightlight = false

func doortoggle(which):
	if current_pwr <= 0:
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
