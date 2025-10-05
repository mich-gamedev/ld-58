extends Node

var active: bool

var money: int
var points_needed: int
var points: int

signal started
signal wave_ended

func start():
	active = true
	started.emit()

func start_wave():
	points_needed += randi_range(60, 120)
