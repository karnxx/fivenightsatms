extends Node3D

var current_spot : Marker3D
var mood = 0.3

var movt = 1

@export var spawnmark : Marker3D

var flashsh

var currentroom

var targetroom

func _ready() -> void:
	global_position = spawnmark.global_position
	current_spot = spawnmark
	currentroom = spawnmark.room

func inimove():
	var neighs = current_spot.neighs
	var mover
	var least 
	
	var markers = get_parent().get_node('steps')
	var rooms = []
	for i in markers.get_children():
		if i.room not in rooms:
			rooms.append(i.room)
	rooms.erase(currentroom)
	targetroom = rooms.pick_random()
	
	if randf() < mood:
		for i in neighs:
			if least == null:
				least = i
			if least.stepstooffice > i.stepstooffice:
				least = i
		move(least)
	else:
		move(selstep())

func selstep():
	var first = {current_spot:null}
	var queue = []
	for i in current_spot.neighs:
		queue.append(i)
	
	while queue:
		var m = queue.pop_front()
		if m.room == targetroom:
			return m
		for n in m.neighs:
			if not first.has(n):
				first[n] = first[m]
				queue.append(n)
	return current_spot

func move(mrakak):
	current_spot = mrakak
	currentroom = mrakak.room
	var twen = create_tween()
	twen.tween_property(self, "global_position", mrakak.global_position, movt)
	movt = randf_range(1, 5)
	
