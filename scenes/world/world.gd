extends Node2D

@onready var anim_tutorial: AnimationPlayer = $Tutorial/AnimationPlayer

func _ready() -> void:
	LoopManager.started.connect(_stop_tutorial)

func _stop_tutorial() -> void:
	anim_tutorial.play(&"RESET")
