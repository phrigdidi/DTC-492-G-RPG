extends CharacterBody2D

@export var speed: float = 200.0
@export var rotation_speed: float = 10.0

func _physics_process(delta):
	# WASD Movement
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_dir * speed
	move_and_slide()

	# Rotate toward mouse cursor
	if get_global_mouse_position().distance_to(global_position) > 0:
		look_at(get_global_mouse_position())
