extends Node2D
class_name World

signal finished()

@export var wheel:Wheel

func game_over() -> void:
	finished.emit()
