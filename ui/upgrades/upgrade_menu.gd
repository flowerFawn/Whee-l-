extends Control
class_name UpgradeMenu

@export var point_counter:Label
@export var upgrade_container:HFlowContainer

signal started_game()

func _ready() -> void:
	SignalBus.science_points_changed.connect(update_points_label)
	Score.science_points = 0
	

func update_points_label(new_science_points:int) -> void:
	point_counter.text = "Points: %d" % new_science_points
	
func get_wheel_info() -> WheelInfo:
	var wheel_info:WheelInfo = WheelInfo.new()
	for child:UpgradeButton in upgrade_container.get_children():
		if child.enabled:
			wheel_info = child.upgrade.upgrade_effect(wheel_info)
	return wheel_info


func _on_button_pressed() -> void:
	started_game.emit()
	visible = false
