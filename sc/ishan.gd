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
			return
		else:
			move(get_parent().get_node('steps').get_node(String(currentroom).left(2) + "2"))
			get_parent().animenter(self,String(currentroom).left(2).right(1), 0)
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

func attack(side):
	isatk = true

func _process(delta: float) -> void:
	if get_parent().plr.cammode == true:
		$Sprite3D.billboard = BaseMaterial3D.BillboardMode.BILLBOARD_FIXED_Y
	else:
		$Sprite3D.billboard = BaseMaterial3D.BillboardMode.BILLBOARD_DISABLED

func selstep():
	var first = {}
	var queue = []
	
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
	current_spot = mrakak
	currentroom = mrakak.room
	$Timer.start()

func _on_body_body_entered(body: Node3D) -> void:
	if body.name == "worldplr":
		canscare = true
		get_parent().scare(self)
