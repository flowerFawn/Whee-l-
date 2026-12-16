extends Node
class_name ScoreClass

var score:int = 0
var science_points:int = 0:
	get:
		return science_points
	set(value):
		science_points = value
		SignalBus.science_points_changed_recieved(science_points)


func add_score(amount:int) -> void:
	score += amount

func convert_score_to_points() -> void:
	const SCORE_TO_POINTS_RATIO:int = 100
	science_points += score / SCORE_TO_POINTS_RATIO
	score = 0
