extends SpotLight3D




func _on_timer_timeout() -> void:
	var rand = randf()
	if rand < 0.3:
		visible = !visible
		$Timer.wait_time = randf_range(0.3, 1)
