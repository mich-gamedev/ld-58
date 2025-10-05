extends CharacterBody2D

@onready var sprite: Node2D = $Sprite

func _ready() -> void:
	velocity = Vector2.ONE * 128
