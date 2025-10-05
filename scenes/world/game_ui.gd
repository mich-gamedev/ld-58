extends Node2D

@onready var score_label: Label = $ScoreLabel
@onready var money_label: RichTextLabel = $HBoxContainer/MoneyLabel
@onready var hp_label: Label = $HBoxContainer/HPLabel



func _physics_process(delta: float) -> void:
	score_label.text = "Score: %04d/%04d" % [LoopManager.points, LoopManager.points_needed]
	money_label.text = "[color=57b069]$%03d[/color]" % LoopManager.money
