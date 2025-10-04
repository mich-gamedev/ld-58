extends Node

var active: bool

signal started

func start():
	active = true
	started.emit()
