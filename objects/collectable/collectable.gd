class_name Collectable extends CharacterBody2D

var last_mouse_pos: Vector2
var overlaps_mouse: bool
var pressing: bool
var falling_in: bool

@export_range(0, 1, 0.01) var weight_multiplier: float = 1
@export var radius: float = 64
@export var worth: int = 1

@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var area: Area2D = $Area2D
@onready var sprite: Node2D = $Sprite
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

const ACCEL: float = 960
var collector: Area2D

func _ready() -> void:
	collision_shape_2d.disabled = true
	anim.play(&"anims/enter")
	await get_tree().physics_frame
	velocity = global_position.direction_to(Vector2(640, 360)).rotated(deg_to_rad(randf_range(-15, 15))) * randf_range(640, 960)

func _physics_process(delta: float) -> void:
	if !falling_in:
		if Input.is_action_just_pressed(&"click") and overlaps_mouse:
			pressing = true
			Player.set_sprite("Grab")
			anim.play(&"anims/grab")
		if Input.is_action_just_released(&"click") and pressing:
			pressing = false
			velocity *= weight_multiplier
			Player.set_sprite("Pointer")
			anim.play(&"anims/drop")
	else:
		velocity = velocity.lerp(global_position.direction_to(collector.get_child(0).global_position) * velocity.length(), 1 - 0.001 ** delta)

	if pressing:
		velocity = (get_global_mouse_position() - last_mouse_pos) / delta
	elif !falling_in:
		velocity = velocity.move_toward(Vector2.ZERO, ACCEL * delta)

	last_mouse_pos = get_global_mouse_position()

func _mouse_enter() -> void:
	overlaps_mouse = true

func _mouse_exit() -> void:
	overlaps_mouse = false

func _area_entered(entered_area: Area2D) -> void:
	if entered_area.is_in_group(&"collector_area"):
		anim.play(&"anims/fall_in")
		falling_in = true
		collector = entered_area
		velocity *= .5
		z_index = -1
		if pressing:
			pressing = false
			Player.set_sprite("Pointer")
	elif entered_area.is_in_group(&"kill_collectables") and !falling_in:
		queue_free()

func _on_area_2d_area_exited(exited_area: Area2D) -> void:
	if exited_area.is_in_group(&"collector_area"):
		falling_in = false
		z_index = 0
		anim.play(&"anims/RESET")

func done_falling() -> void:
	LoopManager.points += worth
	LoopManager.money += worth
	queue_free()
