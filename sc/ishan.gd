extends Node3D

var current_spot : Marker3D
var mood = 0.3

var movt = 1

var flashsh



func inimove():
	var neighs = current_spot.neighs
	var mover
	var least 
	if randf() < mood:
		for i in neighs:
			if least == null:
				least = i
			if least.stepstooffice < i.stepstooffice:
				least = i
		move(least)
	else:
		move(neighs.pick_random())

func move(mrakak):
	current_spot = mrakak
	var twen = create_tween()
	twen.tween_property(self, "global_position", mrakak.global_position, movt)
	movt = randf_range(1, 5)
	
