extends Node3D


func _process(_delta: float) -> void:
	if get_parent().leftdoor == true:
		$left.position.y += 1000
	elif get_parent().leftdoor == false:
		$left.position.y = 0
	if get_parent().rightdoor == true:
		$right.position.y += 1000
	elif get_parent().rightdoor == false:
		$right.position.y = 0
		
