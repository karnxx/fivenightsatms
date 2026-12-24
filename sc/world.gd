extends Node3D

var leftdoor = false
var rightdoor = false

var leftlight = false
var rightlight = false

@onready var plrmoncam = $"camerasys/1A"

var plr

func _ready() -> void:
	plr = get_node('plr')
	

func _process(delta: float) -> void:
	$SpotLight3D2.visible = leftlight
	$SpotLight3D3.visible = rightlight

func doortoggle(which):
	if which == 'l':
		if leftdoor == false:
			leftdoor = true
			$AnimationPlayer.play("left_door_open")
		elif leftdoor == true:
			leftdoor = false
			$AnimationPlayer.play("left_door_close")
	elif which == 'r':
		if rightdoor == false:
			rightdoor = true
			$AnimationPlayer.play("right_door_open")
		elif rightdoor == true:
			rightdoor = false
			$AnimationPlayer.play("right_door_close")
