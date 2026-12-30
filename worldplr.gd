extends CharacterBody3D


var SPEED = 2
var activava = false
var sens = 0.001

var lighta = false

var can_move = true

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and activava:
		rotate_y(-event.relative.x * sens)
		$Camera3D.rotate_x(-event.relative.y * sens)
		$Camera3D.rotation.x = clamp($Camera3D.rotation.x,deg_to_rad(-89.0),deg_to_rad(89.0))
	if Input.is_action_pressed("run"):
		SPEED = 4
	else:
		SPEED = 2
	if Input.is_action_pressed("flash"):
		lighta = true
	else:
		lighta = false
	$Camera3D/SpotLight3D.visible = lighta

func _physics_process(delta: float) -> void:
	if can_move:
		movement(delta) 
	
	$Camera3D/SpotLight3D.visible = activava and Input.is_action_pressed("flash")
	move_and_slide()

func movement(del):
	if activava == false:
		return
	if not is_on_floor():
		velocity += get_gravity() * del
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
