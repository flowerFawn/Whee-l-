extends Node
class_name SignalBusClass

signal air_score_changed(new_score:int)


func air_score_changed_recieved(new_score:int) -> void:
	air_score_changed.emit(new_score)
