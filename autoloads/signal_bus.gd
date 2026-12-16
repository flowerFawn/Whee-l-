extends Node
class_name SignalBusClass

signal air_score_changed(new_score:int)

signal science_points_changed(new_science_points:int)

func air_score_changed_recieved(new_score:int) -> void:
	air_score_changed.emit(new_score)

func science_points_changed_recieved(new_science_points:int) -> void:
	science_points_changed.emit(new_science_points)
