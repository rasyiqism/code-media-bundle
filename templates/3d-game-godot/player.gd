extends MeshInstance3D

@export var speed := 3.0

func _process(delta: float) -> void:
	var dir := Vector3.ZERO
	if Input.is_action_pressed("ui_right"): dir.x += 1
	if Input.is_action_pressed("ui_left"): dir.x -= 1
	if Input.is_action_pressed("ui_down"): dir.z += 1
	if Input.is_action_pressed("ui_up"): dir.z -= 1
	if dir != Vector3.ZERO:
		position += dir.normalized() * speed * delta
