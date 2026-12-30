@tool
extends Node3D

@export var doors: Array[Marker3D]
@export_tool_button("Generate steps") var gen = generate

func generate():
	for m in get_children():
		m.stepstooffice = -1

	var queue = doors.duplicate()
	for d in queue:
		d.stepstooffice = 0

	while queue:
		var current = queue.pop_front()
		for n in current.neighs:
			if n.stepstooffice == -1:
				n.stepstooffice = current.stepstooffice + 1
				queue.append(n)

	for m in get_children():
		for n in m.neighs.duplicate():
			if not n.neighs.has(m):
				var list = n.neighs.duplicate()
				list.append(m)
				n.neighs = list
