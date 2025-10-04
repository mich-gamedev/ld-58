class_name Collectable extends CharacterBody2D

var last_mouse_pos: Vector2
var overlaps_mouse: bool
var pressing: bool

@export_range(0, 1, 0.01) var weight_multiplier: float = 1

const ACCEL: float = 1600

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed(&"click") and overlaps_mouse:
		pressing = true
		Player.set_sprite("Grab")
	if Input.is_action_just_released(&"click"):
		pressing = false
		velocity *= weight_multiplier
		Player.set_sprite("Pointer")

	if pressing:
		velocity = (get_global_mouse_position() - last_mouse_pos) / delta
	else:
		velocity = velocity.move_toward(Vector2.ZERO, ACCEL * delta)

	last_mouse_pos = get_global_mouse_position()

func _mouse_enter() -> void:
	overlaps_mouse = true

func _mouse_exit() -> void:
	overlaps_mouse = false
