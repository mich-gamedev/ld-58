class_name Collector extends Panel

@onready var area: Area2D = $Area2D
@onready var coll_shape: CollisionShape2D = $Area2D/CollisionShape2D

func _ready() -> void:
	_on_resized()

func _on_resized() -> void:
	var rect_size = size - Vector2(64, 64)
	if rect_size < Vector2():
		rect_size = size
	(coll_shape.shape as RectangleShape2D).size = rect_size
	coll_shape.position = rect_size/2  + Vector2(32, 32)
