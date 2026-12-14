extends Control

@export var score_label:Label
@export var air_score_label:Label

func _ready() -> void:
	SignalBus.air_score_changed.connect(update_air_score)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	score_label.text = "%d" % Score.score

func update_air_score(new_air_score:int) -> void:
	air_score_label.text = "%d" % new_air_score
	if new_air_score > 0:
		air_score_label.visible = true
	else:
		air_score_label.visible = false
