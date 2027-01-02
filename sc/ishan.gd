extends Node3D

var current_spot : Marker3D
var mood = 0.3

@export var spawnmark : Marker3D

var flashsh = 0

var currentroom

var sped = 1

var targetroom

var isatk = false

var canscare = false

var lastmark

var lastflas 

var side

enum states {roam, retrea, attk}

var state 

func _ready() -> void:
	global_position = spawnmark.global_position
	current_spot = spawnmark
	currentroom = spawnmark.room
	$Timer.start()

func inimove():
	if isatk:
		return
	
	$Timer.wait_time = randi_range(1,6)
	if String(currentroom).left(2) == "ol" or String(currentroom).left(2) == "or":
		if String(current_spot.name).right(1) == "2":
			get_parent().animenter(self,String(currentroom).left(2).right(1), 1)
			isatk = true
			side = String(currentroom).left(2).right(1)
			var sounds = [preload("uid://d4eg6x7fjj4jx"),preload("uid://cv5pt2kmg55xv")]
			$sounds.stream = sounds.pick_random()
			$sounds.play()
			return
		else:
			move(get_parent().get_node('steps').get_node(String(currentroom).left(2) + "2"))
			get_parent().animenter(self,String(currentroom).left(2).right(1), 0)
			side = String(currentroom).left(2).right(1)
			$Timer.start(4)
			return
	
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
		if mood > 0.8:
			if mood > 1:
				mood -= 0.5
			mood -= round(randf_range(2,4))/10
	else:
		mood += 0.5
		move(selstep())

func _process(delta: float) -> void:
	if get_parent().plr.cammode == true:
		$Sprite3D.billboard = BaseMaterial3D.BillboardMode.BILLBOARD_FIXED_Y
	else:
		$Sprite3D.billboard = BaseMaterial3D.BillboardMode.BILLBOARD_DISABLED

func selstep():
	var first = {}
	var queue = []
	state = states.roam
	for i in current_spot.neighs:
		first[i] = i
		queue.append(i)
	while not queue.is_empty():
		var m = queue.pop_front()
		if m.room == targetroom:
			return first[m]
		for n in m.neighs:
			if n != current_spot and not first.has(n):
				first[n] = first[m]
				queue.append(n)
	return current_spot

func move(mrakak):
	lastmark = current_spot
	var twen = create_tween()
	twen.tween_property(self, "global_position", mrakak.global_position, (global_position.distance_to(mrakak.global_position))/sped)
	var dir = mrakak.global_position - global_position
	rotation.y = atan2(-dir.x, -dir.z)
	await twen.finished
	get_parent().camblur(currentroom)
	current_spot = mrakak
	currentroom = mrakak.room
	get_parent().camblur(currentroom)
	$Timer.start()
	return

func flas():
	var now = Time.get_ticks_msec()/1000
	if lastflas != null:
		if now - lastflas > 2:
			flashsh = 0
	flashsh += 1
	lastflas = now
	if flashsh >= 10:
		retreat()

func retreat():
	var sounds = [preload("uid://b3ipnmfwo60cu"), preload("uid://dgr877ntbx3vg")]
	$sounds.stream = sounds.pick_random()
	$sounds.play()
	var rooms = []
	for i in get_parent().get_node('steps').get_children():
		if i.name.left(2) not in rooms:
			rooms.append(i.name.left(2))
	rooms.erase("ol")
	rooms.erase("or")
	rooms.erase("ha")
	var tget = rooms.pick_random()
	var tgetmarks = []
	for i in get_parent().get_node('steps').get_children():
		if i.name.left(2) == tget:
			tgetmarks.append(i)
	isatk = false
	canscare = false
	flashsh = 0
	get_parent().animenter(self, side, -1)
	visible = false
	state = states.retrea
	await move(tgetmarks.pick_random())
	visible = true
	$Timer.start

func randsound():
	$stimer.wait_time = randi_range(4,10)
	if state == states.roam:
		var sounds = [preload("uid://dcppi6624ffca"), preload("uid://rt12lqtsg8cf"), preload("uid://bcqu6i5bcsex1")]
		$sounds.stream = sounds.pick_random()
		$sounds.play()
	if state == states.attk:
		$sounds.stream = preload("res://ishansounds/didufinishit.mp3")
		$sounds.play()
	if state == states.retrea:
		var sounds = [preload("uid://c63fvlekoxdgk"), preload("uid://s0mgbibqr0rs")]
		$sounds.stream = sounds.pick_random()
		$sounds.play()

func _on_body_body_entered(body: Node3D) -> void:
	if body.name == "worldplr":
		canscare = true
		get_parent().scare(self)
