class_name Player extends Node2D

var twn_bounce: Tween
static var node: Player

@onready var sprite: Node2D = %Sprite

const COLLECTOR = preload("uid://tr2wm5in35jb")
var _temp_collector: Collector
var _base_position: Vector2

func _ready() -> void:
	node = self
	_set_sprite(&"Pointer")

func _process(_delta: float) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	global_position = get_global_mouse_position()
	if _temp_collector:
		var rect = Rect2(_base_position, Vector2()).expand(get_global_mouse_position())
		rect.size = rect.size.min(Vector2.ONE * 216)
		_temp_collector.global_position = rect.position
		_temp_collector.size = rect.size

func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&"click"):
		sprite.scale = Vector2(0.66, 1.33) * 2
		sprite.skew = deg_to_rad(-45)
		if twn_bounce: twn_bounce.kill()
		twn_bounce = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC).set_parallel()
		twn_bounce.tween_property(sprite, ^"scale", Vector2.ONE * 2, 1)
		twn_bounce.tween_property(sprite, ^"skew", 0., 1)
		if !LoopManager.active:
			_temp_collector = COLLECTOR.instantiate()
			get_tree().current_scene.add_child(_temp_collector)
			_base_position = get_global_mouse_position()
	elif event.is_action_released(&"click"):
		if _temp_collector and _temp_collector.size > Vector2(64, 64):
			LoopManager.start()
			_temp_collector = null

func _set_sprite(sprite_name: StringName) -> void:
	for i in sprite.get_children():
		if i is Node2D:
			i.visible = i.name == sprite_name

static func set_sprite(sprite_name: StringName) -> void:
	node._set_sprite(sprite_name)
