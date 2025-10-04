extends Path2D

@export var time_between_balls: float = .66
@export var time_between_cycles: float = 2
@export var max_balls: int
@export var balls: Dictionary[PackedScene, float] = {
	preload("uid://d06e3234nlkcd"): 8.0, # small_collectable.tscn
	preload("uid://jdl6syoxkf0r" ): 1.0  # collectable.tscn
}

@onready var timer: Timer = $Timer

func _ready() -> void:
	await LoopManager.started
	_on_timer_timeout()

func _on_timer_timeout() -> void:
	if get_tree().get_nodes_in_group(&"collectable").size() >= max_balls:
		timer.start(time_between_cycles)
		return
	var rng = RandomNumberGenerator.new()
	var point = curve.sample_baked(randf_range(0, curve.get_baked_length()))
	var scene : PackedScene = balls.keys()[rng.rand_weighted(balls.values())]
	var inst = scene.instantiate()
	inst.global_position = to_global(point)
	print(point)
	get_tree().current_scene.add_child(inst)
	if LoopManager.active: timer.start(time_between_balls)
